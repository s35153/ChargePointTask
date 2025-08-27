//
//  PriorityQueue.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct PriorityQueue<Element> {
    private var elements: [Element] = []
    private let areSorted: (Element, Element) -> Bool
    
    init(sort: @escaping (Element, Element) -> Bool) {
        self.areSorted = sort
    }
    
    var isEmpty: Bool { elements.isEmpty }
    var count: Int { elements.count }
    
    func peek() -> Element? {
        elements.first
    }
    
    mutating func push(_ value: Element) {
        elements.append(value)
        siftUp(from: elements.count - 1)
    }
    
    mutating func pop() -> Element? {
        guard !elements.isEmpty else { return nil }
        if elements.count == 1 {
            return elements.removeFirst()
        }
        elements.swapAt(0, elements.count - 1)
        let popped = elements.removeLast()
        siftDown(from: 0)
        return popped
    }
    
    private mutating func siftUp(from index: Int) {
        var child = index
        var parent = (child - 1) / 2
        while child > 0 && areSorted(elements[child], elements[parent]) {
            elements.swapAt(child, parent)
            child = parent
            parent = (child - 1) / 2
        }
    }
    
    private mutating func siftDown(from index: Int) {
        var parent = index
        while true {
            let left = 2*parent + 1
            let right = 2*parent + 2
            var candidate = parent
            
            if left < elements.count && areSorted(elements[left], elements[candidate]) {
                candidate = left
            }
            if right < elements.count && areSorted(elements[right], elements[candidate]) {
                candidate = right
            }
            if candidate == parent { return }
            
            elements.swapAt(parent, candidate)
            parent = candidate
        }
    }
}

 
