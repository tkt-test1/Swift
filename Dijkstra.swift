//
// Dijkstra.swift
//
// 概要:
//   - ダイクストラ法による単一始点最短経路探索の実装サンプル
//
// 実装機能:
//   - ノード間の辺を追加
//   - 始点から各ノードまでの最短距離を計算
//
// 使用例:
//   var g = Graph(nodeCount: 5)
//   g.addEdge(from: 0, to: 1, weight: 10)
//   g.addEdge(from: 0, to: 2, weight: 3)
//   g.addEdge(from: 2, to: 1, weight: 1)
//   g.addEdge(from: 1, to: 3, weight: 2)
//   g.addEdge(from: 2, to: 3, weight: 8)
//   g.addEdge(from: 3, to: 4, weight: 7)
//   let dist = g.dijkstra(start: 0)
//   print(dist) // [0, 4, 3, 6, 13]

import Foundation

struct Edge {
    let to: Int
    let weight: Int
}

struct State: Comparable {
    let node: Int
    let cost: Int
    
    static func < (lhs: State, rhs: State) -> Bool {
        return lhs.cost < rhs.cost
    }
}

class Graph {
    private var adj: [[Edge]]
    
    init(nodeCount: Int) {
        adj = Array(repeating: [], count: nodeCount)
    }
    
    func addEdge(from u: Int, to v: Int, weight: Int) {
        adj[u].append(Edge(to: v, weight: weight))
    }
    
    func dijkstra(start: Int) -> [Int] {
        let n = adj.count
        var dist = Array(repeating: Int.max, count: n)
        dist[start] = 0
        
        var heap = [State(node: start, cost: 0)]
        
        while !heap.isEmpty {
            heap.sort() // 優先度付きキューの簡易版
            let state = heap.removeFirst()
            
            if state.cost > dist[state.node] { continue }
            
            for edge in adj[state.node] {
                let nextCost = state.cost + edge.weight
                if nextCost < dist[edge.to] {
                    dist[edge.to] = nextCost
                    heap.append(State(node: edge.to, cost: nextCost))
                }
            }
        }
        
        return dist
    }
}

// ===== サンプル実行 =====
var g = Graph(nodeCount: 5)
g.addEdge(from: 0, to: 1, weight: 10)
g.addEdge(from: 0, to: 2, weight: 3)
g.addEdge(from: 2, to: 1, weight: 1)
g.addEdge(from: 1, to: 3, weight: 2)
g.addEdge(from: 2, to: 3, weight: 8)
g.addEdge(from: 3, to: 4, weight: 7)

let dist = g.dijkstra(start: 0)
print("最短距離:", dist)
