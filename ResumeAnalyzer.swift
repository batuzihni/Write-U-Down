import Foundation

struct ResumeAnalyzer {
    static func analyze(_ text: String) -> String {
        let sections = [
            "Header": ["Name", "Email", "LinkedIn", "Portfolio"],
            "Summary": ["passionate", "enthusiastic", "experienced", "motivated", "skilled"],
            "Skills": ["Swift", "Python", "Git", "Agile", "iOS Development", "Java", "C++", "HTML", "CSS", "JavaScript"],
            "Experience": ["Developed", "Implemented", "Led", "Optimized", "Designed", "Managed", "Collaborated"],
            "Projects": ["Built", "Created", "Engineered", "Launched", "Developed", "Deployed"],
            "Education": ["University", "Degree", "GPA", "Bachelor", "Master", "Certification"],
            "Certifications": ["Certified", "Award", "Accredited", "Licensure"]
        ]
        
        let sectionOrder = ["Header", "Summary", "Skills", "Experience", "Projects", "Education", "Certifications"]
        
        var missingSections = [String]()
        var keywordScore = 0
        var improvementTips = ""
        
        // Check for missing sections and keyword match
        for section in sectionOrder {
            if let keywords = sections[section] {
                let sectionPresent = keywords.contains { text.contains($0) }
                if !sectionPresent {
                    missingSections.append(section)
                } else {
                    keywordScore += 10
                }
            }
        }
        
        // Text length analysis
        if text.count < 300 {
            improvementTips += "- Your resume seems too short. Try elaborating on your experiences.\n"
        } else if text.count > 1000 {
            improvementTips += "- Your resume might be too long. Keep it concise (1 page is ideal).\n"
        }
        
        // Bullet point usage check
        if !text.contains("•") && !text.contains("-") {
            improvementTips += "- Use bullet points to improve readability.\n"
        }
        
        // Check for passive phrases
        if text.lowercased().contains("responsible for") {
            improvementTips += "- Avoid passive phrases like 'responsible for'. Use action words like 'Led' or 'Implemented'.\n"
        }
        
        // Check for overuse of personal pronouns like "I"
        if text.lowercased().contains("i am") || text.lowercased().contains("i have") {
            improvementTips += "- Avoid using personal pronouns like 'I'. Focus on the action and outcomes.\n"
        }
        
        // Check for consistency in tense
        let experiences = ["Experience", "Projects"]
        for section in experiences {
            if text.contains(section) {
                let experiencesText = text.split(separator: "\n").filter { $0.contains(section) }
                for experience in experiencesText {
                    if experience.lowercased().contains("was") || experience.lowercased().contains("were") {
                        improvementTips += "- Be consistent in verb tense. Use past tense for previous roles and present tense for current roles.\n"
                        break
                    }
                }
            }
        }
        
        // Check for grammar and spelling issues
        if text.lowercased().contains("reponsible") { // typo example
            improvementTips += "- Check for spelling errors. Ensure that all words are correctly spelled.\n"
        }
        
        // Section-specific feedback
        var feedback = ""
        
        if missingSections.isEmpty {
            feedback += "✅ Your resume includes all essential sections. Great job!\n\n"
        } else {
            feedback += "⚠️ Consider adding the following missing sections in this order: \(missingSections.joined(separator: ", ")).\n\n"
        }
        
        feedback += "💡 Keyword Strength: \(keywordScore)/100. Try adding more relevant skills and action verbs!\n\n"
        
        if !improvementTips.isEmpty {
            feedback += "📝 Suggestions for Improvement:\n\(improvementTips)"
        } else {
            feedback += "🎯 Your resume is well-structured! Just fine-tune minor details."
        }
        
        return feedback
    }
}
