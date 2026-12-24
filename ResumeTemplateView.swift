import SwiftUI

struct ResumeTemplateView: View {
    @Binding var resumeText: String
    @Environment(\.dismiss) var dismiss // This allows us to dismiss the view (go back)

    var body: some View {
        NavigationStack {
            VStack {
                Text("Resume Template")
                    .font(.title)
                    .padding()

                // A simple template, you can customize this as per your app's design
                TextEditor(text: $resumeText)
                    .padding(16)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                    .frame(height: 300)
                
                // Word counter below the text box
                Text("\(wordCount()) words")
                    .font(.footnote)
                    .foregroundColor(.gray)
                    .padding(.top, 4)

                Button("Save Resume") {
                    saveResume() // Save the resume when clicked
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.top, 20)
            }
            .padding()
            .navigationTitle("Resume Template")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(leading: Button("Back") {
                dismiss() // Dismiss the current view and go back
            })
        }
    }
    
    // Save resume to UserDefaults
    private func saveResume() {
        // Check for an existing array in UserDefaults, or create a new one if not found
        var savedResumes = UserDefaults.standard.array(forKey: "savedResumes") as? [String] ?? []
        
        // Append the new resume text
        savedResumes.append(resumeText)
        
        // Store the updated array in UserDefaults
        UserDefaults.standard.set(savedResumes, forKey: "savedResumes")
    }

    // Function to calculate word count
    private func wordCount() -> Int {
        let words = resumeText.split { $0.isWhitespace || $0.isNewline }
        return words.count
    }
}
