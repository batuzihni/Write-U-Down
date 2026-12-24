import SwiftUI

struct SavedResumesView: View {
    @State private var savedResumes: [String] = []

    var body: some View {
        NavigationStack {
            VStack {
                List(savedResumes, id: \.self) { resume in
                    VStack(alignment: .leading) {
                        Text(resume)
                            .font(.body)
                            .lineLimit(1)
                        
                        Button("Delete") {
                            deleteResume(resume)
                        }
                        .foregroundColor(.red)
                        .padding(.top, 4)
                    }
                    .padding(.bottom, 8)
                }
                .onAppear {
                    loadSavedResumes()
                }
            }
            .padding()
            .navigationTitle("Saved Resumes")
            .navigationBarItems(leading: Button("Back") {
                dismiss()
            })
        }
    }
    
    private func loadSavedResumes() {
        savedResumes = UserDefaults.standard.array(forKey: "savedResumes") as? [String] ?? []
    }
    
    private func deleteResume(_ resume: String) {
        savedResumes.removeAll { $0 == resume }
        UserDefaults.standard.set(savedResumes, forKey: "savedResumes")
    }
    
    @Environment(\.dismiss) private var dismiss // Dismiss the current view
}

struct SavedResumesView_Previews: PreviewProvider {
    static var previews: some View {
        SavedResumesView()
    }
}
