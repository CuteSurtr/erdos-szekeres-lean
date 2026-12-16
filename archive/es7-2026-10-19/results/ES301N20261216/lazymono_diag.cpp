#include <bits/stdc++.h>
#include <cadical.hpp>
using namespace std;

static const int BAD4[8][4] = {
    {1,1,0,1}, {0,0,1,0},
    {1,0,1,1}, {0,1,0,0},
    {1,0,0,1}, {0,1,1,0},
    {1,0,1,0}, {0,1,0,1}
};

struct SolverTimer : public CaDiCaL::Terminator {
    chrono::steady_clock::time_point deadline;
    bool hasDeadline = false;
    bool terminate() override {
        if (!hasDeadline) return false;
        return chrono::steady_clock::now() >= deadline;
    }
};

int main(int argc, char** argv) {
    if (argc < 5) {
        cerr << "Usage: lazymono_diag CA CB L_START L_STOP [--rows FILE] [--cube LITS] [--warm FILE] [--dump-cnf OUT.cnf] [--dump-warm OUT.txt] [--time SEC] [--capq K] [--nosig]\n";
        return 1;
    }
    int CA = atoi(argv[1]), CB = atoi(argv[2]), Lstart = atoi(argv[3]), Lstop = atoi(argv[4]);
    string rowsFile = "", warmIn = "", dumpCnf = "", dumpWarm = "";
    vector<int> cubeLits;
    double timeLimit = 0.0;
    int capQ = 5000;
    bool useSig = true;
    for (int i = 5; i < argc; i++) {
        string a = argv[i];
        if (a == "--rows" && i + 1 < argc) rowsFile = argv[++i];
        else if (a == "--warm" && i + 1 < argc) warmIn = argv[++i];
        else if (a == "--dump-cnf" && i + 1 < argc) dumpCnf = argv[++i];
        else if (a == "--dump-warm" && i + 1 < argc) dumpWarm = argv[++i];
        else if (a == "--time" && i + 1 < argc) timeLimit = atof(argv[++i]);
        else if (a == "--capq" && i + 1 < argc) capQ = atoi(argv[++i]);
        else if (a == "--nosig") useSig = false;
        else if (a == "--cube" && i + 1 < argc) {
            stringstream ss(argv[++i]); string tok;
            while (getline(ss, tok, ',')) if (!tok.empty()) cubeLits.push_back(stoi(tok));
        }
    }

    auto t0 = chrono::steady_clock::now();
    auto elapsed = [&]() { return chrono::duration<double>(chrono::steady_clock::now() - t0).count(); };

    // 1. States
    vector<vector<int>> states;
    vector<int> cur(CA);
    function<void(int, int)> gen = [&](int idx, int mx) {
        if (idx == CA) { states.push_back(cur); return; }
        for (int v = 0; v <= mx; v++) { cur[idx] = v; gen(idx + 1, v); }
    };
    gen(0, CB);
    sort(states.begin(), states.end(), [](const vector<int>& a, const vector<int>& b) {
        int sa = accumulate(a.begin(), a.end(), 0);
        int sb = accumulate(b.begin(), b.end(), 0);
        if (sa != sb) return sa < sb;
        return a < b;
    });
    int N = states.size();
    vector<int> capH(N, 0), cupH(N, 0);
    vector<bool> isStart(N, false), isEnd(N, false);
    for (int i = 0; i < N; i++) {
        cupH[i] = states[i][0];
        for (int a = 0; a < CA; a++) if (states[i][a] > 0) capH[i]++;
        if (states[i][0] < CB && states[i][CA - 1] == 0) isStart[i] = true;
        if (states[i][0] == CB && states[i][CA - 1] >= 1) isEnd[i] = true;
    }

    // 2. Refined domains D'
    vector<vector<vector<pair<int,int>>>> Dref(N, vector<vector<pair<int,int>>>(N));
    vector<vector<bool>> can(N, vector<bool>(N, false));
    vector<vector<int>> mn0(N, vector<int>(N, 99)), mx0(N, vector<int>(N, -1));
    vector<vector<int>> mn1(N, vector<int>(N, 99)), mx1(N, vector<int>(N, -1));
    vector<vector<uint32_t>> capMask(N, vector<uint32_t>(N, 0));
    vector<vector<uint32_t>> cupMask(N, vector<uint32_t>(N, 0));
    for (int s = 0; s < N; s++) {
        for (int t = 0; t < N; t++) if (s != t) {
            for (int a = 0; a < CA; a++) {
                if (states[t][a] > states[s][a]) {
                    for (int b = states[s][a] + 1; b <= states[t][a]; b++) {
                        if (a + 1 <= capH[s] + 1 && b <= cupH[s] + 1) {
                            Dref[s][t].push_back({a + 1, b});
                            can[s][t] = true;
                            mn0[s][t] = min(mn0[s][t], a + 1);
                            mx0[s][t] = max(mx0[s][t], a + 1);
                            mn1[s][t] = min(mn1[s][t], b);
                            mx1[s][t] = max(mx1[s][t], b);
                            capMask[s][t] |= (1u << (a + 1));
                            cupMask[s][t] |= (1u << b);
                        }
                    }
                }
            }
        }
    }

    // 3. Forced positive triples TT
    int perms[6][3] = {{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
    int par[6] = {0, 1, 1, 0, 0, 1};
    vector<uint8_t> TT(N * N * N, 0);
    auto idx3 = [&](int a, int b, int c) { return (a * N + b) * N + c; };
    for (int a = 0; a < N; a++)
      for (int b = 0; b < N; b++) if (b != a)
        for (int c = 0; c < N; c++) if (c != a && c != b) {
            int g[3] = {a, b, c}; bool ok = true;
            for (int pi = 0; pi < 6; pi++) {
                int p = g[perms[pi][0]], q = g[perms[pi][1]], r = g[perms[pi][2]];
                if (!(can[p][q] && can[q][r] && can[p][r])) continue;
                int coord = par[pi];
                int mx_qr = coord ? mx1[q][r] : mx0[q][r];
                int mn_pq = coord ? mn1[p][q] : mn0[p][q];
                if (!(mx_qr <= mn_pq)) { ok = false; break; }
            }
            if (ok) TT[idx3(a, b, c)] = 1;
        }

    // 4. Joint reachability
    int amax = CA + 1, bmax = CB + 1;
    vector<vector<vector<bool>>> capOk(N, vector<vector<bool>>(amax + 1, vector<bool>(N, false)));
    vector<vector<vector<bool>>> cupOk(N, vector<vector<bool>>(bmax + 1, vector<bool>(N, false)));
    vector<vector<bool>> jointPair(N, vector<bool>(N, false));
    for (int p = 0; p < N; p++) if (isStart[p]) {
        vector<vector<bool>> cf(amax + 1, vector<bool>(N, false));
        vector<vector<bool>> uf(bmax + 1, vector<bool>(N, false));
        cf[1][p] = true;
        for (int k = 2; k <= amax; k++)
            for (int u = 0; u < N; u++) if (cf[k - 1][u])
                for (int v = 0; v < N; v++)
                    if (can[p][v] && (capMask[u][v] & (1u << (k - 1)))) cf[k][v] = true;
        uf[1][p] = true;
        for (int k = 2; k <= bmax; k++)
            for (int u = 0; u < N; u++) if (uf[k - 1][u])
                for (int v = 0; v < N; v++)
                    if (can[p][v] && (cupMask[u][v] & (1u << (k - 1)))) uf[k][v] = true;
        vector<vector<bool>> cb(amax + 1, vector<bool>(N, false));
        vector<vector<bool>> ub(bmax + 1, vector<bool>(N, false));
        for (int q = 0; q < N; q++)
            if (isEnd[q] && cf[amax][q] && uf[bmax][q]) { jointPair[p][q] = true; cb[amax][q] = true; ub[bmax][q] = true; }
        for (int k = amax - 1; k >= 1; k--)
            for (int u = 0; u < N; u++) if (cf[k][u])
                for (int v = 0; v < N; v++)
                    if (cb[k + 1][v] && (capMask[u][v] & (1u << k))) cb[k][u] = true;
        for (int k = bmax - 1; k >= 1; k--)
            for (int u = 0; u < N; u++) if (uf[k][u])
                for (int v = 0; v < N; v++)
                    if (ub[k + 1][v] && (cupMask[u][v] & (1u << k))) ub[k][u] = true;
        for (int k = 1; k <= amax; k++) for (int u = 0; u < N; u++) capOk[p][k][u] = cf[k][u] && cb[k][u];
        for (int k = 1; k <= bmax; k++) for (int u = 0; u < N; u++) cupOk[p][k][u] = uf[k][u] && ub[k][u];
    }

    // 5. Variables
    int nv = 0;
    auto newVar = [&]() { return ++nv; };
    vector<int> sel(N);
    for (int i = 0; i < N; i++) sel[i] = newVar();
    vector<vector<int>> bef(N, vector<int>(N, 0));
    for (int i = 0; i < N; i++)
      for (int j = i + 1; j < N; j++) { int v = newVar(); bef[i][j] = v; bef[j][i] = -v; }
    vector<vector<vector<int>>> capge(N, vector<vector<int>>(N, vector<int>(CA + 2, 0)));
    vector<vector<vector<int>>> cupge(N, vector<vector<int>>(N, vector<int>(CB + 2, 0)));
    for (int i = 0; i < N; i++)
      for (int j = i + 1; j < N; j++) {
          for (int k = 2; k <= CA; k++) capge[i][j][k] = capge[j][i][k] = newVar();
          for (int k = 2; k <= CB; k++) cupge[i][j][k] = cupge[j][i][k] = newVar();
      }
    vector<int> oriVar(N * N * N, 0);
    for (int a = 0; a < N; a++)
      for (int b = a + 1; b < N; b++)
        for (int c = b + 1; c < N; c++) oriVar[idx3(a, b, c)] = newVar();
    auto oriLit = [&](int a, int b, int c) {
        int inv = (a > b) + (a > c) + (b > c);
        int x[3] = {a, b, c}; sort(x, x + 3);
        int v = oriVar[idx3(x[0], x[1], x[2])];
        return (inv % 2 == 0) ? v : -v;
    };

    CaDiCaL::Solver solver;
    SolverTimer timer;
    if (timeLimit > 0) {
        timer.hasDeadline = true;
        timer.deadline = t0 + chrono::milliseconds((long long)(timeLimit * 1000));
        solver.connect_terminator(&timer);
    }

    vector<vector<int>> allClauses;
    bool recordClauses = !dumpCnf.empty();
    long long nClauses = 0;
    auto addCl = [&](const vector<int>& cl) {
        for (int l : cl) solver.add(l);
        solver.add(0);
        if (recordClauses) allClauses.push_back(cl);
        nClauses++;
    };
    auto addIL = [&](initializer_list<int> lits) {
        for (int l : lits) solver.add(l);
        solver.add(0);
        if (recordClauses) allClauses.emplace_back(lits);
        nClauses++;
    };

    // Fixed states + cube
    addIL({sel[0]});
    addIL({sel[1]});
    for (int l : cubeLits) addIL({l});

    // Empty & domain exclusions
    for (int u = 0; u < N; u++) {
        for (int v = 0; v < N; v++) if (u != v) {
            if (!can[u][v]) { addIL({-sel[u], -sel[v], -bef[u][v]}); continue; }
            vector<vector<bool>> has(CA + 1, vector<bool>(CB + 1, false));
            for (auto [a, b] : Dref[u][v]) has[a][b] = true;
            for (int k = 2; k <= CA; k++) {
                if (mx0[u][v] < k) addIL({-sel[u], -sel[v], -bef[u][v], -capge[u][v][k]});
                if (mn0[u][v] >= k) addIL({-sel[u], -sel[v], -bef[u][v], capge[u][v][k]});
            }
            for (int k = 2; k <= CB; k++) {
                if (mx1[u][v] < k) addIL({-sel[u], -sel[v], -bef[u][v], -cupge[u][v][k]});
                if (mn1[u][v] >= k) addIL({-sel[u], -sel[v], -bef[u][v], cupge[u][v][k]});
            }
            for (int a = mn0[u][v]; a <= mx0[u][v]; a++) {
                for (int b = mn1[u][v]; b <= mx1[u][v]; b++) {
                    if (has[a][b]) continue;
                    vector<int> cl = {-sel[u], -sel[v], -bef[u][v]};
                    if (a >= 2) cl.push_back(-capge[u][v][a]);
                    if (a < CA) cl.push_back(capge[u][v][a + 1]);
                    if (b >= 2) cl.push_back(-cupge[u][v][b]);
                    if (b < CB) cl.push_back(cupge[u][v][b + 1]);
                    addCl(cl);
                }
            }
        }
    }
    // Monotonicity
    for (int i = 0; i < N; i++)
      for (int j = i + 1; j < N; j++) {
          for (int k = 2; k < CA; k++) addIL({-sel[i], -sel[j], -capge[i][j][k + 1], capge[i][j][k]});
          for (int k = 2; k < CB; k++) addIL({-sel[i], -sel[j], -cupge[i][j][k + 1], cupge[i][j][k]});
      }
    // Corner attainment
    for (int t = 1; t < N; t++) {
        for (int a = 0; a < CA; a++) {
            int b = states[t][a];
            if (b == 0) continue;
            if (a + 1 < CA && states[t][a + 1] == b) continue;
            int ca = a + 1, cb = b;
            vector<int> cl = {-sel[t]};
            for (int s = 0; s < N; s++) if (s != t && can[s][t]) {
                bool ok = false;
                for (auto [da, db] : Dref[s][t]) if (da == ca && db == cb) { ok = true; break; }
                if (!ok) continue;
                int w = newVar();
                addIL({-w, sel[s]});
                addIL({-w, bef[s][t]});
                if (ca >= 2 && mn0[s][t] < ca) addIL({-w, capge[s][t][ca]});
                if (ca < CA && mx0[s][t] >= ca + 1) addIL({-w, -capge[s][t][ca + 1]});
                if (cb >= 2 && mn1[s][t] < cb) addIL({-w, cupge[s][t][cb]});
                if (cb < CB && mx1[s][t] >= cb + 1) addIL({-w, -cupge[s][t][cb + 1]});
                cl.push_back(w);
            }
            addCl(cl);
        }
    }
    // Forced triples TT
    for (int a = 0; a < N; a++)
      for (int b = a + 1; b < N; b++)
        for (int c = b + 1; c < N; c++) {
            if (TT[idx3(a, b, c)]) addIL({-sel[a], -sel[b], -sel[c], oriLit(a, b, c)});
            if (TT[idx3(a, c, b)]) addIL({-sel[a], -sel[b], -sel[c], -oriLit(a, b, c)});
        }
    // Transitivity, growth, chains
    vector<vector<int>> Cvar(amax + 1, vector<int>(N * N * N, 0));
    vector<vector<int>> Uvar(bmax + 1, vector<int>(N * N * N, 0));
    vector<array<int, 3>> triples;
    for (int a = 0; a < N; a++)
      for (int b = 0; b < N; b++) if (can[a][b])
        for (int c = 0; c < N; c++) if (c != a && can[b][c]) {
            addIL({-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], bef[a][c]});
            if (!can[a][c]) continue;
            triples.push_back({a, b, c});
            int o = oriLit(a, b, c);
            for (int k = 1; k <= CA; k++) {
                if (mx0[a][b] < k) continue;
                if (k < CA && mn0[b][c] >= k + 1) continue;
                vector<int> cl = {-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], o};
                if (k >= 2 && mn0[a][b] < k) cl.push_back(-capge[a][b][k]);
                if (k < CA) cl.push_back(capge[b][c][k + 1]);
                addCl(cl);
            }
            for (int k = 1; k <= CB; k++) {
                if (mx1[a][b] < k) continue;
                if (k < CB && mn1[b][c] >= k + 1) continue;
                vector<int> cl = {-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], -o};
                if (k >= 2 && mn1[a][b] < k) cl.push_back(-cupge[a][b][k]);
                if (k < CB) cl.push_back(cupge[b][c][k + 1]);
                addCl(cl);
            }
            if (isStart[a]) {
                for (int k = 3; k <= amax; k++) {
                    if (capOk[a][k - 1][b] && capOk[a][k][c] && (capMask[b][c] & (1u << (k - 1)))) {
                        int v = newVar(); Cvar[k][idx3(a, b, c)] = v;
                        if (mn0[b][c] < k - 1) addIL({-sel[a], -sel[b], -sel[c], -v, capge[b][c][k - 1]});
                        if (k <= CA && mx0[b][c] >= k) addIL({-sel[a], -sel[b], -sel[c], -v, -capge[b][c][k]});
                    }
                }
                for (int k = 3; k <= bmax; k++) {
                    if (cupOk[a][k - 1][b] && cupOk[a][k][c] && (cupMask[b][c] & (1u << (k - 1)))) {
                        int v = newVar(); Uvar[k][idx3(a, b, c)] = v;
                        if (mn1[b][c] < k - 1) addIL({-sel[a], -sel[b], -sel[c], -v, cupge[b][c][k - 1]});
                        if (k <= CB && mx1[b][c] >= k) addIL({-sel[a], -sel[b], -sel[c], -v, -cupge[b][c][k]});
                    }
                }
                if (Cvar[3][idx3(a, b, c)]) {
                    vector<int> cl = {-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], o, Cvar[3][idx3(a, b, c)]};
                    if (mx0[a][b] >= 2) cl.push_back(capge[a][b][2]);
                    if (CA >= 3 && mx0[b][c] >= 3) cl.push_back(capge[b][c][3]);
                    addCl(cl);
                }
                if (Uvar[3][idx3(a, b, c)]) {
                    vector<int> cl = {-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], -o, Uvar[3][idx3(a, b, c)]};
                    if (mx1[a][b] >= 2) cl.push_back(cupge[a][b][2]);
                    if (CB >= 3 && mx1[b][c] >= 3) cl.push_back(cupge[b][c][3]);
                    addCl(cl);
                }
            }
        }
    // Polygon endpoints
    vector<vector<int>> CE(N, vector<int>(N, 0)), UE(N, vector<int>(N, 0));
    for (auto [p, u, q] : triples) {
        if (!jointPair[p][q]) continue;
        int vc = Cvar[amax][idx3(p, u, q)];
        if (vc) { if (!CE[p][q]) CE[p][q] = newVar(); addIL({-sel[p], -sel[u], -sel[q], -vc, CE[p][q]}); }
        int vu = Uvar[bmax][idx3(p, u, q)];
        if (vu) { if (!UE[p][q]) UE[p][q] = newVar(); addIL({-sel[p], -sel[u], -sel[q], -vu, UE[p][q]}); }
    }
    for (int p = 0; p < N; p++)
      for (int q = 0; q < N; q++)
        if (CE[p][q] && UE[p][q]) addIL({-sel[p], -sel[q], -CE[p][q], -UE[p][q]});

    // Optional rows
    if (!rowsFile.empty()) {
        ifstream rf(rowsFile); string line;
        while (getline(rf, line)) {
            if (line.empty() || isalpha(line[0])) continue;
            stringstream ss(line); int dem, sz;
            if (!(ss >> dem >> sz)) continue;
            vector<int> sup(sz);
            for (int i = 0; i < sz; i++) ss >> sup[i];
            if (dem == 1) {
                vector<int> cl;
                for (int s : sup) cl.push_back(-sel[s]);
                addCl(cl);
            }
        }
    }

    // Incremental Sinz sequential counter up to Kmax = Lstop + 1 holes!
    vector<int> holeLits;
    for (int i = 2; i < N; i++) holeLits.push_back(-sel[i]);
    int m = holeLits.size();
    int Kmax = min(m, Lstop + 1);
    vector<vector<int>> sc(m, vector<int>(Kmax + 1, 0));
    for (int i = 0; i < m; i++)
        for (int j = 1; j <= min(i + 1, Kmax); j++)
            sc[i][j] = newVar();
    addIL({-holeLits[0], sc[0][1]});
    for (int i = 1; i < m; i++) {
        addIL({-holeLits[i], sc[i][1]});
        addIL({-sc[i - 1][1], sc[i][1]});
        int lim = min(i + 1, Kmax);
        for (int j = 2; j <= lim; j++) {
            if (j <= i) addIL({-sc[i - 1][j], sc[i][j]});
            addIL({-holeLits[i], -sc[i - 1][j - 1], sc[i][j]});
        }
    }

    // Lazy activation structures
    auto qkey = [](int a, int b, int c, int d) -> uint64_t {
        return ((uint64_t)a) | ((uint64_t)b << 8) | ((uint64_t)c << 16) | ((uint64_t)d << 24);
    };
    auto chkey = [](int kind, int k, int a, int b, int c, int d) -> uint64_t {
        return ((uint64_t)a) | ((uint64_t)b << 8) | ((uint64_t)c << 16) | ((uint64_t)d << 24)
             | ((uint64_t)k << 32) | ((uint64_t)kind << 40);
    };
    unordered_set<uint64_t> sigAct, chAct;
    vector<array<int,4>> sigList;
    vector<array<int,6>> chList;

    auto activateSig = [&](int a, int b, int c, int d) {
        uint64_t k = qkey(a, b, c, d);
        if (!sigAct.insert(k).second) return;
        sigList.push_back({a, b, c, d});
        int tr[4] = {oriLit(a, b, c), oriLit(a, b, d), oriLit(a, c, d), oriLit(b, c, d)};
        for (int bi = 0; bi < 8; bi++) {
            addIL({-sel[a], -sel[b], -sel[c], -sel[d], -bef[a][b], -bef[b][c], -bef[c][d],
                   BAD4[bi][0] ? -tr[0] : tr[0],
                   BAD4[bi][1] ? -tr[1] : tr[1],
                   BAD4[bi][2] ? -tr[2] : tr[2],
                   BAD4[bi][3] ? -tr[3] : tr[3]});
        }
    };
    auto activateCh = [&](int kind, int k, int a, int b, int c, int d) {
        uint64_t key = chkey(kind, k, a, b, c, d);
        if (!chAct.insert(key).second) return;
        chList.push_back({kind, k, a, b, c, d});
        int o = oriLit(b, c, d);
        if (kind == 0) {
            int v1 = Cvar[k][idx3(a, b, c)], v2 = Cvar[k + 1][idx3(a, c, d)];
            vector<int> cl = {-sel[a], -sel[b], -sel[c], -sel[d], -v1, -bef[c][d], o, v2};
            if (k + 1 <= CA && mx0[c][d] >= k + 1) cl.push_back(capge[c][d][k + 1]);
            addCl(cl);
        } else {
            int v1 = Uvar[k][idx3(a, b, c)], v2 = Uvar[k + 1][idx3(a, c, d)];
            vector<int> cl = {-sel[a], -sel[b], -sel[c], -sel[d], -v1, -bef[c][d], -o, v2};
            if (k + 1 <= CB && mx1[c][d] >= k + 1) cl.push_back(cupge[c][d][k + 1]);
            addCl(cl);
        }
    };

    // Load warm activations if provided
    if (!warmIn.empty()) {
        ifstream wf(warmIn);
        string typ;
        while (wf >> typ) {
            if (typ == "S") {
                int a, b, c, d; wf >> a >> b >> c >> d;
                if (useSig) activateSig(a, b, c, d);
            } else if (typ == "C") {
                int kind, k, a, b, c, d; wf >> kind >> k >> a >> b >> c >> d;
                activateCh(kind, k, a, b, c, d);
            }
        }
    }

    long long eagerCl = nClauses;
    cout << "Built lazymono_diag: N=" << N << " vars=" << nv << " eager_clauses=" << eagerCl
         << " warm_sig=" << sigList.size() << " warm_ch=" << chList.size() << " t=" << fixed << setprecision(2) << elapsed() << "s" << endl;

    mt19937 rng(1);
    auto valLit = [&](int lit) -> bool {
        int v = solver.val(abs(lit));
        return (lit > 0) ? (v > 0) : (v < 0);
    };

    int lastUnsatL = -1;
    int finalStatus = 0; // 20 = UNSAT at Lstop, 10 = SAT model, 0 = timeout
    for (int L = Lstart; L <= Lstop; L++) {
        int it = 0;
        double tL = elapsed();
        while (true) {
            it++;
            if (L + 1 <= Kmax) solver.assume(-sc[m - 1][L + 1]);
            int res = solver.solve();
            if (res == 20) {
                cout << "UNSAT L=" << L << " (N(" << CA+CB << "," << CA+2 << "," << CB+2 << ") <= " << N - L - 1
                     << ") it=" << it << " sigAct=" << sigList.size() << " chAct=" << chList.size()
                     << " clauses=" << nClauses << " level_t=" << elapsed() - tL << "s total_t=" << elapsed() << "s" << endl;
                lastUnsatL = L;
                finalStatus = 20;
                break;
            } else if (res == 10) {
                // Check violated quadruples!
                vector<int> occ;
                for (int i = 0; i < N; i++) if (solver.val(sel[i]) > 0) occ.push_back(i);
                int kocc = occ.size();
                vector<pair<int,int>> ord;
                for (int u : occ) {
                    int rk = 0;
                    for (int v : occ) if (v != u && valLit(bef[v][u])) rk++;
                    ord.push_back({rk, u});
                }
                sort(ord.begin(), ord.end());
                vector<int> seq(kocc);
                for (int i = 0; i < kocc; i++) seq[i] = ord[i].second;

                vector<array<int,4>> newSig;
                vector<array<int,6>> newCh;

                // Pre-fetch orient values for occupied triples
                // For speed: direct lookup
                for (int i = 0; i < kocc; i++) {
                    int a = seq[i];
                    bool aStart = isStart[a];
                    for (int j = i + 1; j < kocc; j++) {
                        int b = seq[j];
                        for (int l = j + 1; l < kocc; l++) {
                            int c = seq[l];
                            bool o_abc = valLit(oriLit(a, b, c));
                            // Check active C_k(a,b,c) and U_k(a,b,c)
                            int cActiveMask = 0, uActiveMask = 0;
                            if (aStart) {
                                for (int kk = 3; kk < amax; kk++) {
                                    int v = Cvar[kk][idx3(a, b, c)];
                                    if (v && solver.val(v) > 0) cActiveMask |= (1 << kk);
                                }
                                for (int kk = 3; kk < bmax; kk++) {
                                    int v = Uvar[kk][idx3(a, b, c)];
                                    if (v && solver.val(v) > 0) uActiveMask |= (1 << kk);
                                }
                            }
                            for (int r = l + 1; r < kocc; r++) {
                                int d = seq[r];
                                bool o_bcd = valLit(oriLit(b, c, d));
                                if (useSig) {
                                    bool o_abd = valLit(oriLit(a, b, d));
                                    bool o_acd = valLit(oriLit(a, c, d));
                                    int chg = (o_abc != o_abd) + (o_abd != o_acd) + (o_acd != o_bcd);
                                    if (chg >= 2 && !sigAct.count(qkey(a, b, c, d))) {
                                        newSig.push_back({a, b, c, d});
                                    }
                                }
                                if (cActiveMask && !o_bcd) {
                                    for (int kk = 3; kk < amax; kk++) if (cActiveMask & (1 << kk)) {
                                        int v2 = Cvar[kk + 1][idx3(a, c, d)];
                                        if (v2 && solver.val(v2) < 0) {
                                            bool needCap = !(kk + 1 <= CA && mx0[c][d] >= kk + 1 && valLit(capge[c][d][kk + 1]));
                                            if (needCap && !chAct.count(chkey(0, kk, a, b, c, d)))
                                                newCh.push_back({0, kk, a, b, c, d});
                                        }
                                    }
                                }
                                if (uActiveMask && o_bcd) {
                                    for (int kk = 3; kk < bmax; kk++) if (uActiveMask & (1 << kk)) {
                                        int v2 = Uvar[kk + 1][idx3(a, c, d)];
                                        if (v2 && solver.val(v2) < 0) {
                                            bool needCup = !(kk + 1 <= CB && mx1[c][d] >= kk + 1 && valLit(cupge[c][d][kk + 1]));
                                            if (needCup && !chAct.count(chkey(1, kk, a, b, c, d)))
                                                newCh.push_back({1, kk, a, b, c, d});
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                if (newSig.empty() && newCh.empty()) {
                    cout << "SAT_MODEL L=" << L << " occ=" << kocc << " holes=" << N - kocc
                         << " it=" << it << " sigAct=" << sigList.size() << " chAct=" << chList.size()
                         << " t=" << elapsed() << "s" << endl;
                    finalStatus = 10;
                    break;
                }
                // Always add ALL chain violations (few and crucial!), cap signotope violations at capQ
                if ((int)newSig.size() > capQ) {
                    shuffle(newSig.begin(), newSig.end(), rng);
                    newSig.resize(capQ);
                }
                for (auto& q : newSig) activateSig(q[0], q[1], q[2], q[3]);
                for (auto& c : newCh) activateCh(c[0], c[1], c[2], c[3], c[4], c[5]);
                if (it <= 5 || it % 20 == 0) {
                    cout << "  it=" << it << " L=" << L << " +sig=" << newSig.size() << " +ch=" << newCh.size()
                         << " totSig=" << sigList.size() << " totCh=" << chList.size()
                         << " clauses=" << nClauses << " t=" << elapsed() << "s" << endl;
                }
            } else {
                cout << "TIMEOUT L=" << L << " it=" << it << " sigAct=" << sigList.size()
                     << " chAct=" << chList.size() << " clauses=" << nClauses << " t=" << elapsed() << "s" << endl;
                finalStatus = 0;
                break;
            }
        }
        if (finalStatus != 20) break;
    }

    if (!dumpWarm.empty()) {
        ofstream wf(dumpWarm);
        for (auto& q : sigList) wf << "S " << q[0] << " " << q[1] << " " << q[2] << " " << q[3] << "\n";
        for (auto& c : chList) wf << "C " << c[0] << " " << c[1] << " " << c[2] << " " << c[3] << " " << c[4] << " " << c[5] << "\n";
    }
    if (!dumpCnf.empty() && lastUnsatL >= 0) {
        FILE* f = fopen(dumpCnf.c_str(), "w");
        long long totC = (long long)allClauses.size() + (lastUnsatL + 1 <= Kmax ? 1 : 0);
        fprintf(f, "p cnf %d %lld\n", nv, totC);
        for (auto& cl : allClauses) {
            for (int l : cl) fprintf(f, "%d ", l);
            fprintf(f, "0\n");
        }
        if (lastUnsatL + 1 <= Kmax) fprintf(f, "%d 0\n", -sc[m - 1][lastUnsatL + 1]);
        fclose(f);
        cout << "Dumped certifiable CNF " << dumpCnf << " (L=" << lastUnsatL << ", vars=" << nv << ", clauses=" << totC << ")" << endl;
    }
    return finalStatus;
}
