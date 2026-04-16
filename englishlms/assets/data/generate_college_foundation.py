import json
import os

def mc(q_id, question, options, correct_index):
    return {
        "id": q_id,
        "type": "multiple_choice",
        "question": question,
        "options": [{"text": opt, "isCorrect": i == correct_index} for i, opt in enumerate(options)]
    }

def fb(q_id, question, correct_text):
    return {
        "id": q_id,
        "type": "fill_blank",
        "question": question,
        "options": [{"text": correct_text, "isCorrect": True}]
    }

def exp(q_id, title, content, examples):
    return {
        "id": q_id,
        "type": "grammar_explanation",
        "question": "Grammar Focus",
        "options": [],
        "data": {
            "title": title,
            "content": content,
            "examples": examples
        }
    }

def generate_college_foundation():
    days = []
    
    # topics mix: School (1-5) + College (6-10)
    # Day 1 & 2 will have unique hand-crafted feelings in the script
    
    for d in range(1, 31):
        day_lessons = []
        
        # Define topics for the day
        school_topics = [
            "Present Simple Tense", "Sentence Formation", "Daily Greetings", 
            "Parts of Speech", "Reading: Short Story", "Subject-Verb Agreement",
            "Present Continuous", "Modal Verbs (Can/May)", "Asking Directions",
            "Past Simple Basics", "Future Simple (Will)", "Articles (A/An/The)",
            "Prepositions", "Adjectives & Adverbs", "Conjunctions",
            "Wh- Questions", "Present Perfect", "Passive Voice Intro",
            "Direct/Indirect Speech", "Conditional Sentences (If)", 
            "Homophones", "Synonyms & Antonyms", "Idiomatic Expressions",
            "Punctuation Rules", "Letter Writing", "Essay Structure",
            "Reading: News Snippet", "Describing People", "Describing Places", "Review of Level 2"
        ]
        college_topics = [
            "Professional Introductions", "Resumes: Personal Details", "Interview: Punctuality",
            "Business Email: Formal Tone", "Presentation: Body Language", "Interview: Body Language",
            "Resumes: Skill Section", "Business Email: Requests", "Presentation: Opening Hooks",
            "Interview: Common Questions", "Networking Basics", "Meeting Etiquette",
            "Email: Professional Follow-up", "Resume: Work Experience", "Interview: Handling Stress",
            "Presentation: Visual Aids", "Email: Meeting Invitations", "Telephone Etiquette",
            "Resume: Formatting Tips", "Interview: STAR Method", "Presentation: Q&A Session",
            "Professional Vocabulary", "Conflict Resolution", "Workplace Diversity",
            "Resume: Power Verbs", "Interview: Salary Discussion", "Presentation: Closing",
            "Real-Life: Negotiation", "LinkedIn Profile Basics", "Review of Level 3"
        ]
        
        # Pick topics for the day
        s_topic = school_topics[d-1]
        c_topic = college_topics[d-1]
        
        for l in range(1, 11):
            lesson_id = d * 100 + l
            q_base = lesson_id * 10
            
            is_school = l <= 5
            topic = s_topic if is_school else c_topic
            focus_area = "Foundation" if is_school else "Professional"
            
            day_lessons.append({
                "lessonId": lesson_id,
                "title": f"L{l} ({focus_area}): {topic}",
                "questions": [
                    exp(q_base + 1, topic, f"Mastering {topic} for better {focus_area.lower()} English.", [f"Example 1 of {topic}", f"Example 2 of {topic}"]),
                    mc(q_base + 2, f"Which is the correct use of {topic}?", ["Standard Version", "Incorrect Version", "Informal Version", "None"], 0),
                    fb(q_base + 3, f"Complete for {topic}: 'The goal is to ____.'", "succeed"),
                    mc(q_base + 4, f"How does {topic} help in {focus_area.lower()} communication?", ["Efficiency", "Complexity", "Decoration", "No help"], 0),
                    mc(q_base + 5, f"Identify the formal context for {topic}:", ["Office", "Home", "Park", "Cinema"], 0)
                ]
            })
            
        days.append({
            "day": d,
            "lessons": day_lessons,
            "test": {
                "testId": d,
                "title": f"Day {d} Hybrid Mastery Test",
                "questions": [
                    mc(d * 1000 + 1, f"Check Foundation ({s_topic}):", ["Correct", "Wrong"], 0),
                    mc(d * 1000 + 2, f"Check Professional ({c_topic}):", ["Correct", "Wrong"], 0),
                    fb(d * 1000 + 3, "Fill the professional term:", "interview"),
                    mc(d * 1000 + 4, "Is your grammar improving?", ["Yes", "Maybe"], 0),
                    mc(d * 1000 + 5, "Ready for the next day?", ["Yes", "No"], 0)
                ]
            }
        })

    data = {
        "levelId": 4,
        "title": "College Foundation",
        "tag": "Hybrid (L2 + L3)",
        "days": days
    }
    
    output_path = r"d:\intern-project\englishlms\assets\data\college_foundation_level.json"
    with open(output_path, "w") as f:
        json.dump(data, f, indent=2)
    print(f"Generated {output_path} with 30 days and 10 lessons per day.")

if __name__ == "__main__":
    generate_college_foundation()
