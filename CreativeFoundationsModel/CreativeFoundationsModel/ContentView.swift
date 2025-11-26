//
//  ContentView.swift
//  CreativeFoundationsModel
//
//  Created by Mohamed Kaid on 11/26/25.
//

import SwiftUI
import FoundationModels


struct ContentView: View {
    
    @State var taskList: [CreativityTaskModel] = []
    let currentTopic: String = "Creativity"
    let modelSession = LanguageModelSession()
    
    var body: some View {
        NavigationStack{
            VStack{
                Button {
                    Task {
                        try await generate5Tasks()
                    }
                } label: {
                    Text("Generate")
                        .fontWeight(.semibold)
                }
                // Button styling & effects
                .tint(.purple)
                .buttonStyle(.glass)
                .shadow(radius: 5)
                .disabled(modelSession.isResponding)
                
            
                if taskList.isEmpty {
                    EmptyView()
                } else {
                    List{
                        
                        ForEach(taskList){task in
                            HStack(spacing:5){
                                Text(task.vibeEmoji)
                                    .font(.title)
                                Text(task.creativeGoal)
                                    .font(.headline)
                                Text(task.whyItHelps)
                                    .font(.headline)
                                    
                            }
                            .padding()
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
        }
    }
    
    
    func clearAllRecommendations() {
        taskList.removeAll()
    }
    
    
    func generateTask() async throws {
        let result = try await modelSession.respond(
            to: """
                Give the user ONE specific, real-world task they can do to spark creativity for this goal. It should be concrete and actionable, like 'go to a live concert and write down 5 things you notice about the crowd' or 'read 3 random pages from a book and turn one sentence into a lyric'. Speak directly to the user.\(taskList)
                """,
            generating: CreativityTaskModel.self
            
        )
        
        taskList.append(result.content)
    }
    
    func generate5Tasks()async throws {
        for _ in 0..<5 {
            try await generateTask()
        }
    }
}

#Preview {
    ContentView()
}
