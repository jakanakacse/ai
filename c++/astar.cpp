#include <bits/stdc++.h>
using namespace std;

vector<pair<int, int>> adj[100];
int h[100];

void astar(int start, int target)
{
    priority_queue<pair<int, int>> pq;
    unordered_map<int, int> g;

    pq.push({-h[start], start});
    g[start] = 0;

    while (!pq.empty())
    {
        int curr = pq.top().second;
        pq.pop();

        cout << curr << " ";

        if (curr == target)
        {
            cout << "\nTarget reached!" << endl;
            return;
        }

        for (auto edge : adj[curr])
        {
            int neighbor = edge.first;
            int weight = edge.second;
            int new_g = g[curr] + weight;

            if (g.find(neighbor) == g.end() || new_g < g[neighbor])
            {
                g[neighbor] = new_g;
                int f = new_g + h[neighbor];
                pq.push({-f, neighbor});
            }
        }
    }
}


int main()
{
    int n, m;
    cin >> n >> m;

    for (int i = 1; i <= n; i++)
    {
        cin >> h[i];
    }

    for (int i = 0; i < m; i++)
    {
        int u, v, w;
        cin >> u >> v >> w;
        adj[u].push_back({v, w});
        adj[v].push_back({u, w});
    }

    int start, target;
    cin >> start >> target;

    astar(start, target);
}
