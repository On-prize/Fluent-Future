
import json

def generate_college_level():
    days = []
    
    # helper for multiple choice
    def mc(id, q, options, correct_idx):
        opts = []
        for i, opt in enumerate(options):
            opts.append({"text": opt, "isCorrect": i == correct_idx})
        return {"id": id, "type": "multiple_choice", "question": q, "options": opts}

    # Day 1 - Unique: Interview & Resume basics
    days.append({
        "day": 1,
        "lessons": [
            {
                "lessonId": 3011, 
                "title": "Interview English: Tell me about yourself", 
                "questions": [
                    mc(30111, "What is the best way to start an elevator pitch?", ["My name is... and I have X years of experience", "I am looking for any job", "I don't know much about this"], 0),
                    mc(30112, "Which 'Tell me about yourself' approach is standard?", ["Past-Present-Future", "Random facts", "Favorite hobbies"], 0),
                    mc(30113, "Should you mention personal hobbies in a job interview introduction?", ["Only if relevant to culture/soft skills", "Always", "Never"], 0),
                    mc(30114, "What should be the tone of your introduction?", ["Professional and confident", "Arrogant", "Quiet and shy"], 0),
                    mc(30115, "How long should a standard verbal introduction be?", ["1-2 minutes", "10 minutes", "5 seconds"], 0)
                ]
            },
            {
                "lessonId": 3012, 
                "title": "Resume English: Action Verbs", 
                "questions": [
                    mc(30121, "Instead of 'I worked on', use which verb?", ["Spearheaded", "Did", "Looked at"], 0),
                    mc(30122, "Which verb best describes managing a team?", ["Orchestrated", "Talked to", "Saw"], 0),
                    mc(30123, "What is a better word for 'helped' in a resume?", ["Collaborated with", "Supported", "Was there"], 0),
                    mc(30124, "For a sales achievement, use:", ["Generated $50k revenue", "Sold stuff", "Handled money"], 0),
                    mc(30125, "Resume bullet points should start with:", ["Action verbs", "Pronouns like 'I'", "Full sentences"], 0)
                ]
            },
            {
                "lessonId": 3013, 
                "title": "Advanced Grammar: Perfect Tense", 
                "questions": [
                    mc(30131, "Correct: 'I ____ for this company for 5 years.'", ["have worked", "work", "was working"], 0),
                    mc(30132, "When do we use Present Perfect?", ["Action started in past, continues to now", "Specific past time", "Future guess"], 0),
                    mc(30133, "Which is correct?", ["I have finished the project already", "I finish the project now", "I was finishing project yesterday"], 0),
                    mc(30134, "Difference between 'gone' and 'been'?", ["Gone means still there, Been means returned", "Same thing", "One is future"], 0),
                    mc(30135, "Choose the correct question:", ["Have you ever been abroad?", "Did you ever been abroad?", "You have been abroad?"], 0)
                ]
            },
            {
                "lessonId": 3014, 
                "title": "Real-Life Conversation: Small Talk", 
                "questions": [
                    mc(30141, "Safe topic for professional small talk?", ["Industry trends", "Personal finances", "Politics"], 0),
                    mc(30142, "How to respond to 'How have you been?'", ["Great! Busy with some exciting projects.", "I am tired.", "Why?", ], 0),
                    mc(30143, "Good follow-up question for small talk?", ["What do you like most about your role?", "How much do you earn?", "When do you leave?"], 0),
                    mc(30144, "Eye contact should be...", ["Natural and consistent", "Staring constantly", "Looking at floor"], 0),
                    mc(30145, "Small talk is used to...", ["Build rapport", "Waste time", "Show off"], 0)
                ]
            },
            {
                "lessonId": 3015, 
                "title": "Email Writing: Professional Opening", 
                "questions": [
                    mc(30151, "Standard formal greeting:", ["Dear Mr. Smith,", "Hey Smith,", "Hi there!"], 0),
                    mc(30152, "If name is unknown, use:", ["Dear Hiring Manager,", "To whoever,", "Hello team,"], 0),
                    mc(30153, "Opening to follow up on a meeting:", ["Thank you for your time yesterday.", "I am writing again.", "Did you see me?"], 0),
                    mc(30154, "Subject lines should be:", ["Clear and concise", "Empty", "Long paragraphs"], 0),
                    mc(30155, "Which is most professional?", ["I am writing to inquire about...", "I want to know...", "Give me info on..."], 0)
                ]
            }
        ],
        "test": {"testId": 301, "title": "Day 1 College Test", "questions": [mc(30191, "Best resume verb?", ["Implemented", "Did", "Saw"], 0), mc(30192, "Formal closing?", ["Sincerely,", "Bye,", "Thanks"], 0), mc(30193, "Elevator pitch length?", ["60 seconds", "1 hour", "1 sec"], 0), mc(30194, "Greeting name known?", ["Dear [Name],", "Hey,", "Hello,"], 0), mc(30195, "Interview tone?", ["Professional", "Casual", "Angry"], 0)]}
    })

    # Day 2 - Unique: Presentation & Advanced Conversation
    days.append({
        "day": 2,
        "lessons": [
            {
                "lessonId": 3021, 
                "title": "Presentation Skills: Hooking the Audience", 
                "questions": [
                    mc(30211, "A 'Hook' in a presentation is:", ["The opening to grab attention", "The final slide", "A joke"], 0),
                    mc(30212, "Effective hook type?", ["A startling statistic", "Reading the title slide", "Coughing"], 0),
                    mc(30213, "Body language for presentations?", ["Open and engaging", "Arms crossed", "Hands in pockets"], 0),
                    mc(30214, "Rule for presentation slides?", ["Minimize text, use visuals", "Max text possible", "No visuals"], 0),
                    mc(30215, "Where should you look?", ["Around the room at people", "At the ceiling", "At the notes"], 0)
                ]
            },
            {
                "lessonId": 3022, 
                "title": "Advanced Grammar: Conditionals", 
                "questions": [
                    mc(30221, "Second Conditional: 'If I ___ you, I would accept.'", ["were", "am", "was"], 0),
                    mc(30222, "First Conditional refers to:", ["Real possibilities in future", "Imaginary past", "Scientific facts"], 0),
                    mc(30223, "Third Conditional: 'If I had known, I ____ come.'", ["would have", "will", "would"], 0),
                    mc(30224, "Scientific fact (Zero Conditional):", ["If you heat ice, it melts.", "If it rains, I cry.", "If I win, I happy."], 0),
                    mc(30225, "Choose the correct 'If' clause:", ["If I were rich...", "If I am rich...", "If I will be rich..."], 0)
                ]
            },
            {
                "lessonId": 3023, 
                "title": "Interview English: Behavioral Questions", 
                "questions": [
                    mc(30231, "The STAR method stands for:", ["Situation, Task, Action, Result", "Start, Talk, Act, Run", "See, Think, Ask, Reply"], 0),
                    mc(30232, "Question 'Tell me about a conflict':", ["Shows problem-solving skills", "Is a trick to fire you", "Doesn't matter"], 0),
                    mc(30233, "Which part of STAR is most important?", ["Action - what YOU did", "Situation - the background", "Nothing"], 0),
                    mc(30234, "Example of behavioral question:", ["Tell me about a time you failed.", "What is your name?", "Do you like coffee?"], 0),
                    mc(30235, "Result in STAR should be:", ["Measurable or specific", "Vague", "Sad"], 0)
                ]
            },
            {
                "lessonId": 3024, 
                "title": "Email Writing: Requesting Action", 
                "questions": [
                    mc(30241, "Polite way to ask for a reply:", ["I look forward to hearing from you.", "Reply me soon.", "Answer now."], 0),
                    mc(30242, "Asking for a meeting:", ["Would you be available for a brief call?", "I want to talk.", "Call me."], 0),
                    mc(30243, "Setting a deadline politely:", ["Could you please provide this by Friday?", "Do it by Friday.", "I need it now."], 0),
                    mc(30244, "Which is most formal?", ["I would appreciate it if...", "Can you...", "Do..."], 0),
                    mc(30245, "Closing for a request:", ["Thank you in advance,", "Bye,", "See ya,"], 0)
                ]
            },
            {
                "lessonId": 3025, 
                "title": "Real-Life Conversation: Disagreeing Politely", 
                "questions": [
                    mc(30251, "Phrase for polite disagreement:", ["I see your point, however...", "You are wrong.", "No way."], 0),
                    mc(30252, "Softening the blow:", ["I'm afraid I have a different view.", "That's stupid.", "I disagree."], 0),
                    mc(30253, "Asking for clarification:", ["Can you help me understand your perspective?", "What did you say?", "Huh?"], 0),
                    mc(30254, "Why be polite when disagreeing?", ["To maintain professional relationships", "To hide your anger", "To lie"], 0),
                    mc(30255, "Tone for disagreement?", ["Calm and objective", "Loud and angry", "Sarcastic"], 0)
                ]
            }
        ],
        "test": {"testId": 302, "title": "Day 2 College Test", "questions": [mc(30291, "STAR method 'R'?", ["Result", "Run", "Read"], 0), mc(30292, "Conditional for 'If I were you'?", ["Second", "First", "Third"], 0), mc(30293, "Presentation 'Hook' aim?", ["Grab attention", "End talk", "Check mic"], 0), mc(30294, "Polite disagreement?", ["I see your point, but...", "Wrong.", "Stop."], 0), mc(30295, "Requesting reply?", ["I look forward to hearing...", "Reply now.", "Txt me."], 0)]}
    })

    # Day 3 to 30 - Rotating Topics
    subtopics = [
        ("Interview English", "Salary Negotiation", "Managing Expectations"),
        ("Advanced Grammar", "Passive Voice", "Formal Reports"),
        ("Presentation Skills", "Q&A Handling", "Thinking on Your Feet"),
        ("Email Writing", "Difficult News", "Professionalism"),
        ("Resume English", "Cover Letters", "Personal Branding"),
        ("Real-Life Conversation", "Networking", "Building Connections"),
        ("Interview English", "Group Interviews", "Team Dynamics"),
        ("Advanced Grammar", "Inversions", "Emphatic Speech"),
        ("Presentation Skills", "Visual Aids", "Enhancing Clarity"),
        ("Email Writing", "International Etiquette", "Cultural Awareness"),
        ("Resume English", "LinkedIn Profiles", "Digital Presence"),
        ("Real-Life Conversation", "Active Listening", "Engagement"),
        ("Interview English", "Questioning the Interviewer", "Culture Fit"),
        ("Advanced Grammar", "Modals", "Nuance in Meaning"),
        ("Presentation Skills", "Closing Strong", "Call to Action")
    ]

    for d in range(3, 31):
        idx = (d - 3) % len(subtopics)
        topic, sub, detail = subtopics[idx]
        day_lessons = []
        for l in range(1, 6):
            l_id = 3000 + d*10 + l
            l_title = f"{topic}: {sub} - Part {l}"
            l_questions = []
            for q in range(1, 6):
                q_id = 30000 + d*1000 + l*100 + q
                l_questions.append(mc(q_id, f"Identify the correct {topic} strategy for {sub}.", [f"Professional {detail}", "Casual approach", "Ignore it"], 0))
            day_lessons.append({"lessonId": l_id, "title": l_title, "questions": l_questions})
            
        days.append({
            "day": d,
            "lessons": day_lessons,
            "test": {"testId": 300 + d, "title": f"Day {d} College Test", "questions": [mc(30000+d*1000+991, f"Review {topic}", [detail, "Wrong Option"], 0) for _ in range(5)]}
        })

    full_data = {
        "levelId": 3,
        "title": "College",
        "tag": "Fluency + Professional English",
        "days": days
    }

    with open(r'd:\intern-project\englishlms\assets\data\college_level.json', 'w') as f:
        json.dump(full_data, f, indent=2)

if __name__ == "__main__":
    generate_college_level()
