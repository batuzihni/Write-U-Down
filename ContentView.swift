import SwiftUI
import UniformTypeIdentifiers
import PDFKit

struct ContentView: View {
    @State private var resumeText: String = ""
    @State private var feedback: String = "Your feedback will appear here."
    @State private var showFilePicker: Bool = false
    @State private var isTextBoxExpanded: Bool = false
    @State private var isShowingTemplate: Bool = false // State to trigger template view
    @State private var showAlert: Bool = false // State for the alert
    @State private var isFeedbackExpanded: Bool = false // State to expand the feedback view
    @State private var showSavedResumes: Bool = false // State for the saved resumes view

    var body: some View {
        NavigationStack {
            ZStack {
                // Set background color to a subtle gray for dark mode
                Color(UIColor.secondarySystemBackground) // Light gray for light mode and darker gray for dark mode
                    .edgesIgnoringSafeArea(.all)
                
                VStack {
                    // "Write U Down" text with color that adapts to light/dark mode
                    Text("Write U Down")
                        .font(.custom("Helvetica Neue", size: 30)) // Apple standard font
                        .foregroundColor(Color(UIColor.label)) // Adapts to dark/light mode automatically
                        .padding(.top, 50)
                        .padding(.bottom, 40)
                        .frame(maxWidth: .infinity, alignment: .center) // Center the text
                        .shadow(radius: 5) // Optional shadow for depth

                    // TextEditor with a background color that adapts to light/dark mode
                    TextEditor(text: $resumeText)
                        .frame(height: isTextBoxExpanded ? 300 : 150)
                        .padding(16)
                        .background(Color(UIColor.secondarySystemBackground)) // Adapts to dark/light mode
                        .cornerRadius(12)
                        .onTapGesture {
                            withAnimation {
                                isTextBoxExpanded.toggle()
                            }
                        }

                    // Word counter view
                    Text("\(wordCount()) words")
                        .font(.footnote)
                        .foregroundColor(Color(UIColor.secondaryLabel)) // Adapts to dark/light mode
                        .padding(.top, 4)
                    
                    Spacer()

                    // Buttons section with adaptive background colors
                    HStack {
                        Button("Upload PDF") {
                            showFilePicker = true
                        }
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12) // Subtle corner radius
                        .shadow(radius: 5)

                        Button("Analyze Resume") {
                            if resumeText.isEmpty {
                                showAlert = true // Trigger the alert if text is empty
                            } else {
                                feedback = ResumeAnalyzer.analyze(resumeText)

                                // Adjust the layout after analyzing the resume
                                withAnimation {
                                    isFeedbackExpanded = true
                                }
                            }
                        }
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12) // Subtle corner radius
                        .shadow(radius: 5)
                    }
                    
                    Spacer()
                    
                    ScrollView {
                        VStack {
                            Text(feedback)
                                .padding()
                                .multilineTextAlignment(.leading)
                                .font(.system(size: 16))
                                .foregroundColor(Color(UIColor.label)) // Adapts to dark/light mode
                                .frame(maxHeight: isFeedbackExpanded ? .infinity : 200) // Feedback area expands

                            // Button to expand the feedback into a new screen
                            Button(action: {
                                isFeedbackExpanded = true // Expand the feedback area
                            }) {
                                Text("Expand")
                                    .font(.footnote)
                                    .foregroundColor(.blue)
                                    .padding(.top, 8)
                            }
                        }
                    }
                    .frame(height: 200)
                    .padding(.bottom)
                    
                    Spacer()
                }
                .padding()
                .background(Color(UIColor.systemBackground)) // Background adapts to light/dark mode
                .cornerRadius(20)
                .shadow(radius: 10)

                // Custom bottom navigation bar, stretched to screen width and extended to bottom
                VStack {
                    Spacer()
                    HStack {
                        Button(action: {
                            // Navigate to Saved Resumes view
                            showSavedResumes.toggle()
                        }) {
                            Text("Saved Resumes")
                                .font(.headline)
                                .foregroundColor(Color(UIColor.tertiaryLabel)) // Adapts to dark/light mode
                                .padding()
                        }
                        .sheet(isPresented: $showSavedResumes) {
                            SavedResumesView()
                        }
                        
                        Spacer()

                        Button(action: {
                            // Action to show resume template
                            isShowingTemplate.toggle()
                        }) {
                            Image(systemName: "plus")
                                .font(.title)
                                .foregroundColor(Color(UIColor.tertiaryLabel)) // Adapts to dark/light mode
                                .padding()
                        }
                        .sheet(isPresented: $isShowingTemplate) {
                            // Resume template view
                            ResumeTemplateView(resumeText: $resumeText)
                        }
                    }
                    .frame(maxWidth: .infinity) // Make it stretch across the screen
                    .padding()
                    .background(Color(UIColor.systemBackground)) // Background adapts to light/dark mode
                    .cornerRadius(16) // Subtle corner radius for the bottom bar
                    .shadow(radius: 5)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom) // Stretch the bar to the bottom
            }
            .statusBar(hidden: false) // Ensure the status bar is visible
        }
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("Input Required"),
                message: Text("Please upload or write your resume."),
                dismissButton: .default(Text("OK"))
            )
        }
    }
    
    // Function to calculate word count
    private func wordCount() -> Int {
        let words = resumeText.split { !$0.isLetter }
        return words.count
    }
}

// UIColor extension to handle hex color (for light/dark mode)
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        scanner.currentIndex = scanner.string.startIndex
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        
        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
