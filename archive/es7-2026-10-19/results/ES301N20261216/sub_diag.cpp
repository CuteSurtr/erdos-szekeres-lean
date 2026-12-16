#include <bits/stdc++.h>
using namespace std;

// sub_diag: Coupled-subset CNF generator for diagonal ETV N(CA+CB, CA+2, CB+2).
// Given a subset S of distinct state indices (0..N-1), emits a CNF asserting that
// ALL states in S are occupied in a real (CA+2)-cap-free, (CB+2)-cup-free, (CA+CB)-gon-free set.
// Clauses:
//   1. Empty domains: D'(u->v) empty => -bef[u][v]
//   2. Domain exclusions for (a,b) not in D'(u->v)
//   3. Threshold monotonicity
//   4. Forced positive triples TT[a,b,c]
//   5. Transitivity + Cap/Cup growth with ceilings CA, CB
//   6. Full signotope packets on feasible chronological 4-tuples in S (unless --nosig)
//   7. Exact-level (CA+1)-cap and (CB+1)-cup chains with common endpoints forbidden
//      NOTE: since S is a subset of all states, a chain inside S still has edges with d_1 = 1..CA
//      and d_2 = 1..CB, and we forbid any (CA+1)-cap + (CB+1)-cup sharing endpoints inside S!
//      (Wait: an octagon inside S uses only points of S, so restricting chains to S is 100% sound!)

static const int BAD4[8][4] = {
    {1,1,0,1}, {0,0,1,0},
    {1,0,1,1}, {0,1,0,0},
    {1,0,0,1}, {0,1,1,0},
    {1,0,1,0}, {0,1,0,1}
};

int main(int argc, char** argv) {
    if (argc < 5) {
        cerr << "Usage: sub_diag CA CB OUT.cnf s0,s1,... [--nosig]\n";
        return 1;
    }
    int CA = atoi(argv[1]), CB = atoi(argv[2]);
    string outPath = argv[3];
    vector<int> S;
    {
        stringstream ss(argv[4]);
        string tok;
        while (getline(ss, tok, ',')) if (!tok.empty()) S.push_back(stoi(tok));
    }
    bool useSig = true;
    for (int i = 5; i < argc; i++) if (string(argv[i]) == "--nosig") useSig = false;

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
    int Nall = states.size();
    int n = S.size();
    vector<int> capH(n, 0), cupH(n, 0);
    for (int i = 0; i < n; i++) {
        assert(0 <= S[i] && S[i] < Nall);
        cupH[i] = states[S[i]][0];
        for (int a = 0; a < CA; a++) if (states[S[i]][a] > 0) capH[i]++;
    }

    vector<bool> isStart(n, false), isEnd(n, false);
    for (int i = 0; i < n; i++) {
        if (states[S[i]][0] < CB && states[S[i]][CA - 1] == 0) isStart[i] = true;
        if (states[S[i]][0] == CB && states[S[i]][CA - 1] >= 1) isEnd[i] = true;
    }

    vector<vector<vector<pair<int,int>>>> Dref(n, vector<vector<pair<int,int>>>(n));
    vector<vector<bool>> can(n, vector<bool>(n, false));
    vector<vector<int>> mn0(n, vector<int>(n, 99)), mx0(n, vector<int>(n, -1));
    vector<vector<int>> mn1(n, vector<int>(n, 99)), mx1(n, vector<int>(n, -1));
    vector<vector<uint32_t>> capMask(n, vector<uint32_t>(n, 0));
    vector<vector<uint32_t>> cupMask(n, vector<uint32_t>(n, 0));
    for (int u = 0; u < n; u++) {
        for (int v = 0; v < n; v++) if (u != v) {
            for (int a = 0; a < CA; a++) {
                if (states[S[v]][a] > states[S[u]][a]) {
                    for (int b = states[S[u]][a] + 1; b <= states[S[v]][a]; b++) {
                        if (a + 1 <= capH[u] + 1 && b <= cupH[u] + 1) {
                            Dref[u][v].push_back({a + 1, b});
                            can[u][v] = true;
                            mn0[u][v] = min(mn0[u][v], a + 1);
                            mx0[u][v] = max(mx0[u][v], a + 1);
                            mn1[u][v] = min(mn1[u][v], b);
                            mx1[u][v] = max(mx1[u][v], b);
                            capMask[u][v] |= (1u << (a + 1));
                            cupMask[u][v] |= (1u << b);
                        }
                    }
                }
            }
        }
    }

    int perms[6][3] = {{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
    int par[6] = {0, 1, 1, 0, 0, 1};
    vector<uint8_t> TT(n * n * n, 0);
    auto idx3 = [&](int a, int b, int c) { return (a * n + b) * n + c; };
    for (int a = 0; a < n; a++)
      for (int b = 0; b < n; b++) if (b != a)
        for (int c = 0; c < n; c++) if (c != a && c != b) {
            int g[3] = {a, b, c};
            bool ok = true;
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

    int amax = CA + 1, bmax = CB + 1;
    vector<vector<vector<bool>>> capOk(n, vector<vector<bool>>(amax + 1, vector<bool>(n, false)));
    vector<vector<vector<bool>>> cupOk(n, vector<vector<bool>>(bmax + 1, vector<bool>(n, false)));
    vector<vector<bool>> jointPair(n, vector<bool>(n, false));
    for (int p = 0; p < n; p++) if (isStart[p]) {
        vector<vector<bool>> cf(amax + 1, vector<bool>(n, false));
        vector<vector<bool>> uf(bmax + 1, vector<bool>(n, false));
        cf[1][p] = true;
        for (int k = 2; k <= amax; k++)
            for (int u = 0; u < n; u++) if (cf[k - 1][u])
                for (int v = 0; v < n; v++)
                    if (can[p][v] && (capMask[u][v] & (1u << (k - 1)))) cf[k][v] = true;
        uf[1][p] = true;
        for (int k = 2; k <= bmax; k++)
            for (int u = 0; u < n; u++) if (uf[k - 1][u])
                for (int v = 0; v < n; v++)
                    if (can[p][v] && (cupMask[u][v] & (1u << (k - 1)))) uf[k][v] = true;
        vector<vector<bool>> cb(amax + 1, vector<bool>(n, false));
        vector<vector<bool>> ub(bmax + 1, vector<bool>(n, false));
        for (int q = 0; q < n; q++) {
            if (isEnd[q] && cf[amax][q] && uf[bmax][q]) {
                jointPair[p][q] = true; cb[amax][q] = true; ub[bmax][q] = true;
            }
        }
        for (int k = amax - 1; k >= 1; k--)
            for (int u = 0; u < n; u++) if (cf[k][u])
                for (int v = 0; v < n; v++)
                    if (cb[k + 1][v] && (capMask[u][v] & (1u << k))) cb[k][u] = true;
        for (int k = bmax - 1; k >= 1; k--)
            for (int u = 0; u < n; u++) if (uf[k][u])
                for (int v = 0; v < n; v++)
                    if (ub[k + 1][v] && (cupMask[u][v] & (1u << k))) ub[k][u] = true;
        for (int k = 1; k <= amax; k++) for (int u = 0; u < n; u++) capOk[p][k][u] = cf[k][u] && cb[k][u];
        for (int k = 1; k <= bmax; k++) for (int u = 0; u < n; u++) cupOk[p][k][u] = uf[k][u] && ub[k][u];
    }

    int nv = 0;
    auto newVar = [&]() { return ++nv; };
    vector<vector<int>> bef(n, vector<int>(n, 0));
    for (int i = 0; i < n; i++)
      for (int j = i + 1; j < n; j++) { int v = newVar(); bef[i][j] = v; bef[j][i] = -v; }
    vector<vector<vector<int>>> capge(n, vector<vector<int>>(n, vector<int>(CA + 2, 0)));
    vector<vector<vector<int>>> cupge(n, vector<vector<int>>(n, vector<int>(CB + 2, 0)));
    for (int i = 0; i < n; i++)
      for (int j = i + 1; j < n; j++) {
          for (int k = 2; k <= CA; k++) capge[i][j][k] = capge[j][i][k] = newVar();
          for (int k = 2; k <= CB; k++) cupge[i][j][k] = cupge[j][i][k] = newVar();
      }
    vector<int> oriVar(n * n * n, 0);
    for (int a = 0; a < n; a++)
      for (int b = a + 1; b < n; b++)
        for (int c = b + 1; c < n; c++) oriVar[idx3(a, b, c)] = newVar();
    auto oriLit = [&](int a, int b, int c) {
        int inv = (a > b) + (a > c) + (b > c);
        int x[3] = {a, b, c}; sort(x, x + 3);
        int v = oriVar[idx3(x[0], x[1], x[2])];
        return (inv % 2 == 0) ? v : -v;
    };

    vector<vector<int>> clauses;
    auto emit = [&](initializer_list<int> lits) { clauses.emplace_back(lits); };
    auto emitVec = [&](const vector<int>& lits) { clauses.push_back(lits); };

    // 1-2. Empty & domain exclusions
    for (int u = 0; u < n; u++) {
        for (int v = 0; v < n; v++) if (u != v) {
            if (!can[u][v]) { emit({-bef[u][v]}); continue; }
            vector<vector<bool>> has(CA + 1, vector<bool>(CB + 1, false));
            for (auto [a, b] : Dref[u][v]) has[a][b] = true;
            for (int k = 2; k <= CA; k++) {
                if (mx0[u][v] < k) emit({-bef[u][v], -capge[u][v][k]});
                if (mn0[u][v] >= k) emit({-bef[u][v], capge[u][v][k]});
            }
            for (int k = 2; k <= CB; k++) {
                if (mx1[u][v] < k) emit({-bef[u][v], -cupge[u][v][k]});
                if (mn1[u][v] >= k) emit({-bef[u][v], cupge[u][v][k]});
            }
            for (int a = mn0[u][v]; a <= mx0[u][v]; a++) {
                for (int b = mn1[u][v]; b <= mx1[u][v]; b++) {
                    if (has[a][b]) continue;
                    vector<int> cl = {-bef[u][v]};
                    if (a >= 2) cl.push_back(-capge[u][v][a]);
                    if (a < CA) cl.push_back(capge[u][v][a + 1]);
                    if (b >= 2) cl.push_back(-cupge[u][v][b]);
                    if (b < CB) cl.push_back(cupge[u][v][b + 1]);
                    emitVec(cl);
                }
            }
        }
    }
    // 3. Monotonicity
    for (int i = 0; i < n; i++)
      for (int j = i + 1; j < n; j++) {
          for (int k = 2; k < CA; k++) emit({-capge[i][j][k + 1], capge[i][j][k]});
          for (int k = 2; k < CB; k++) emit({-cupge[i][j][k + 1], cupge[i][j][k]});
      }
    // 4. Forced triples
    for (int a = 0; a < n; a++)
      for (int b = a + 1; b < n; b++)
        for (int c = b + 1; c < n; c++) {
            if (TT[idx3(a, b, c)]) emit({oriLit(a, b, c)});
            if (TT[idx3(a, c, b)]) emit({-oriLit(a, b, c)});
        }
    // 5. Transitivity, growth, chains
    vector<vector<int>> Cvar(amax + 1, vector<int>(n * n * n, 0));
    vector<vector<int>> Uvar(bmax + 1, vector<int>(n * n * n, 0));
    vector<array<int, 3>> triples;
    for (int a = 0; a < n; a++)
      for (int b = 0; b < n; b++) if (can[a][b])
        for (int c = 0; c < n; c++) if (c != a && can[b][c]) {
            emit({-bef[a][b], -bef[b][c], bef[a][c]});
            if (!can[a][c]) continue;
            triples.push_back({a, b, c});
            int o = oriLit(a, b, c);
            for (int k = 1; k <= CA; k++) {
                if (mx0[a][b] < k) continue;
                if (k < CA && mn0[b][c] >= k + 1) continue;
                vector<int> cl = {-bef[a][b], -bef[b][c], o};
                if (k >= 2 && mn0[a][b] < k) cl.push_back(-capge[a][b][k]);
                if (k < CA) cl.push_back(capge[b][c][k + 1]);
                emitVec(cl);
            }
            for (int k = 1; k <= CB; k++) {
                if (mx1[a][b] < k) continue;
                if (k < CB && mn1[b][c] >= k + 1) continue;
                vector<int> cl = {-bef[a][b], -bef[b][c], -o};
                if (k >= 2 && mn1[a][b] < k) cl.push_back(-cupge[a][b][k]);
                if (k < CB) cl.push_back(cupge[b][c][k + 1]);
                emitVec(cl);
            }
            if (isStart[a]) {
                for (int k = 3; k <= amax; k++) {
                    if (capOk[a][k - 1][b] && capOk[a][k][c] && (capMask[b][c] & (1u << (k - 1)))) {
                        int v = newVar(); Cvar[k][idx3(a, b, c)] = v;
                        if (mn0[b][c] < k - 1) emit({-v, capge[b][c][k - 1]});
                        if (k <= CA && mx0[b][c] >= k) emit({-v, -capge[b][c][k]});
                    }
                }
                for (int k = 3; k <= bmax; k++) {
                    if (cupOk[a][k - 1][b] && cupOk[a][k][c] && (cupMask[b][c] & (1u << (k - 1)))) {
                        int v = newVar(); Uvar[k][idx3(a, b, c)] = v;
                        if (mn1[b][c] < k - 1) emit({-v, cupge[b][c][k - 1]});
                        if (k <= CB && mx1[b][c] >= k) emit({-v, -cupge[b][c][k]});
                    }
                }
                if (Cvar[3][idx3(a, b, c)]) {
                    vector<int> cl = {-bef[a][b], -bef[b][c], o, Cvar[3][idx3(a, b, c)]};
                    if (mx0[a][b] >= 2) cl.push_back(capge[a][b][2]);
                    if (CA >= 3 && mx0[b][c] >= 3) cl.push_back(capge[b][c][3]);
                    emitVec(cl);
                }
                if (Uvar[3][idx3(a, b, c)]) {
                    vector<int> cl = {-bef[a][b], -bef[b][c], -o, Uvar[3][idx3(a, b, c)]};
                    if (mx1[a][b] >= 2) cl.push_back(cupge[a][b][2]);
                    if (CB >= 3 && mx1[b][c] >= 3) cl.push_back(cupge[b][c][3]);
                    emitVec(cl);
                }
            }
        }
    // 6. Quadruples
    vector<vector<int>> succ(n);
    for (int u = 0; u < n; u++) for (int v = 0; v < n; v++) if (can[u][v]) succ[u].push_back(v);
    for (auto [a, b, c] : triples) {
        for (int d : succ[c]) {
            if (d == a || d == b || !can[a][d] || !can[b][d]) continue;
            if (useSig) {
                int tr[4] = {oriLit(a, b, c), oriLit(a, b, d), oriLit(a, c, d), oriLit(b, c, d)};
                for (int bi = 0; bi < 8; bi++) {
                    emit({-bef[a][b], -bef[b][c], -bef[c][d],
                          BAD4[bi][0] ? -tr[0] : tr[0],
                          BAD4[bi][1] ? -tr[1] : tr[1],
                          BAD4[bi][2] ? -tr[2] : tr[2],
                          BAD4[bi][3] ? -tr[3] : tr[3]});
                }
            }
            if (isStart[a]) {
                int o = oriLit(b, c, d);
                for (int k = 3; k < amax; k++) {
                    int v1 = Cvar[k][idx3(a, b, c)], v2 = Cvar[k + 1][idx3(a, c, d)];
                    if (v1 && v2) {
                        vector<int> cl = {-v1, -bef[c][d], o, v2};
                        if (k + 1 <= CA && mx0[c][d] >= k + 1) cl.push_back(capge[c][d][k + 1]);
                        emitVec(cl);
                    }
                }
                for (int k = 3; k < bmax; k++) {
                    int v1 = Uvar[k][idx3(a, b, c)], v2 = Uvar[k + 1][idx3(a, c, d)];
                    if (v1 && v2) {
                        vector<int> cl = {-v1, -bef[c][d], -o, v2};
                        if (k + 1 <= CB && mx1[c][d] >= k + 1) cl.push_back(cupge[c][d][k + 1]);
                        emitVec(cl);
                    }
                }
            }
        }
    }
    // 7. Polygon exclusion
    vector<vector<int>> CE(n, vector<int>(n, 0)), UE(n, vector<int>(n, 0));
    for (auto [p, u, q] : triples) {
        if (!jointPair[p][q]) continue;
        int vc = Cvar[amax][idx3(p, u, q)];
        if (vc) { if (!CE[p][q]) CE[p][q] = newVar(); emit({-vc, CE[p][q]}); }
        int vu = Uvar[bmax][idx3(p, u, q)];
        if (vu) { if (!UE[p][q]) UE[p][q] = newVar(); emit({-vu, UE[p][q]}); }
    }
    for (int p = 0; p < n; p++)
      for (int q = 0; q < n; q++)
        if (CE[p][q] && UE[p][q]) emit({-CE[p][q], -UE[p][q]});

    FILE* f = fopen(outPath.c_str(), "w");
    fprintf(f, "p cnf %d %zu\n", nv, clauses.size());
    for (auto& cl : clauses) {
        for (int l : cl) fprintf(f, "%d ", l);
        fprintf(f, "0\n");
    }
    fclose(f);
    return 0;
}
