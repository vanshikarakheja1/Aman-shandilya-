-- ============================================================
-- SkillBridge AI - Complete Seed Data
-- Version: 1.0.0
-- Description: Realistic seed data with Indian companies & cities
-- ============================================================

-- ============================================================
-- DOMAINS (15 career domains)
-- ============================================================

INSERT INTO domains (name, slug, description, icon, color, skills, sort_order) VALUES
('Software Engineering', 'software-engineering', 'Build scalable software systems, APIs, and applications', '💻', '#6366f1', ARRAY['Python', 'JavaScript', 'Java', 'C++', 'SQL', 'Git', 'REST APIs', 'System Design'], 1),
('Data Science & ML', 'data-science-ml', 'Analyze data, build predictive models and AI solutions', '🤖', '#8b5cf6', ARRAY['Python', 'Machine Learning', 'TensorFlow', 'PyTorch', 'SQL', 'Statistics', 'Data Visualization', 'Deep Learning'], 2),
('Web Development', 'web-development', 'Create modern web applications with latest technologies', '🌐', '#3b82f6', ARRAY['HTML', 'CSS', 'JavaScript', 'React', 'Node.js', 'TypeScript', 'Next.js', 'Tailwind CSS'], 3),
('Mobile Development', 'mobile-development', 'Develop iOS and Android mobile applications', '📱', '#10b981', ARRAY['React Native', 'Flutter', 'Swift', 'Kotlin', 'Android', 'iOS', 'Dart', 'Firebase'], 4),
('DevOps & Cloud', 'devops-cloud', 'Manage infrastructure, CI/CD pipelines and cloud services', '☁️', '#f59e0b', ARRAY['AWS', 'Docker', 'Kubernetes', 'Linux', 'Terraform', 'CI/CD', 'Azure', 'GCP'], 5),
('UI/UX Design', 'ui-ux-design', 'Design intuitive user interfaces and experiences', '🎨', '#ec4899', ARRAY['Figma', 'Adobe XD', 'User Research', 'Prototyping', 'Wireframing', 'Design Systems', 'Accessibility', 'Sketch'], 6),
('Cybersecurity', 'cybersecurity', 'Protect systems from threats and vulnerabilities', '🔐', '#ef4444', ARRAY['Network Security', 'Ethical Hacking', 'OWASP', 'Penetration Testing', 'Cryptography', 'SOC', 'Firewalls', 'Linux'], 7),
('Product Management', 'product-management', 'Lead product vision, strategy and cross-functional teams', '📊', '#14b8a6', ARRAY['Agile', 'Scrum', 'Product Roadmap', 'User Stories', 'Market Research', 'Analytics', 'JIRA', 'OKRs'], 8),
('Digital Marketing', 'digital-marketing', 'Drive growth through digital channels and campaigns', '📣', '#f97316', ARRAY['SEO', 'SEM', 'Social Media', 'Content Marketing', 'Email Marketing', 'Analytics', 'Google Ads', 'Meta Ads'], 9),
('Finance & FinTech', 'finance-fintech', 'Financial analysis, modeling and fintech innovation', '💰', '#22c55e', ARRAY['Financial Modeling', 'Excel', 'Python', 'Accounting', 'Valuation', 'Risk Management', 'Bloomberg', 'SQL'], 10),
('Human Resources', 'human-resources', 'Talent acquisition, people management and HR operations', '👥', '#a855f7', ARRAY['Recruitment', 'HRMS', 'Payroll', 'Performance Management', 'L&D', 'Labor Law', 'Excel', 'Communication'], 11),
('Business Analytics', 'business-analytics', 'Transform business data into actionable insights', '📈', '#0ea5e9', ARRAY['SQL', 'Tableau', 'Power BI', 'Excel', 'Python', 'R', 'Statistics', 'Data Storytelling'], 12),
('Blockchain & Web3', 'blockchain-web3', 'Build decentralized applications and smart contracts', '⛓️', '#f59e0b', ARRAY['Solidity', 'Ethereum', 'Smart Contracts', 'Web3.js', 'DeFi', 'NFT', 'Rust', 'Cryptography'], 13),
('Content & Copywriting', 'content-copywriting', 'Create compelling content and marketing copy', '✍️', '#06b6d4', ARRAY['Content Strategy', 'SEO Writing', 'Copywriting', 'Social Media', 'Blogging', 'Email Writing', 'Research', 'Editing'], 14),
('Operations & Supply Chain', 'operations-supply-chain', 'Optimize business operations and logistics', '🏭', '#84cc16', ARRAY['Supply Chain', 'Logistics', 'ERP', 'Six Sigma', 'Lean', 'Procurement', 'Inventory Management', 'SAP'], 15);

-- ============================================================
-- ASSESSMENT QUESTIONS (80 questions - ~5-6 per domain)
-- ============================================================

-- ---- Software Engineering (10 questions) ----
INSERT INTO assessment_questions (domain, question, options, correct_answer, explanation, difficulty) VALUES

('Software Engineering', 
'What is the time complexity of binary search on a sorted array of n elements?',
'["O(n)", "O(log n)", "O(n log n)", "O(1)"]',
'B',
'Binary search repeatedly divides the search interval in half, resulting in O(log n) time complexity. Each step eliminates half of the remaining elements.',
'easy'),

('Software Engineering',
'Which design pattern ensures a class has only one instance and provides a global access point to it?',
'["Factory Pattern", "Observer Pattern", "Singleton Pattern", "Strategy Pattern"]',
'C',
'The Singleton Pattern restricts a class to a single instance and provides a global access point. It is used for shared resources like config managers, database connections, and loggers.',
'medium'),

('Software Engineering',
'In REST API design, which HTTP method is idempotent but NOT safe?',
'["GET", "POST", "PUT", "DELETE"]',
'C',
'PUT is idempotent (calling it multiple times produces the same result) but not safe because it modifies server state. GET is both safe and idempotent. POST is neither. DELETE is idempotent but not safe.',
'medium'),

('Software Engineering',
'What does SOLID stand for in object-oriented programming principles?',
'["Single, Open, Liskov, Interface, Dependency", "Simple, Object, Linked, Interface, Design", "Single, Optimized, Linked, Interface, Dependency", "Structured, Open, Liskov, Integrated, Design"]',
'A',
'SOLID stands for: Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, and Dependency Inversion. These are five principles for writing maintainable OOP code.',
'medium'),

('Software Engineering',
'Which data structure would you use to implement a "recently visited pages" browser history feature?',
'["Queue", "Stack", "Heap", "Trie"]',
'B',
'A Stack (LIFO - Last In, First Out) is perfect for browser history. The most recently visited page is pushed to the top. Going back pops the current page, revealing the previous one.',
'easy'),

('Software Engineering',
'What is the output of: print(type([])==type(list())) in Python?',
'["False", "True", "TypeError", "None"]',
'B',
'Both [] and list() create an empty list of type <class list>. The == comparison between two identical types returns True.',
'easy'),

('Software Engineering',
'In Git, what is the difference between git merge and git rebase?',
'["No difference, they are aliases", "Merge preserves history with a merge commit, rebase rewrites history linearly", "Rebase is faster than merge", "Merge only works on remote branches"]',
'B',
'git merge combines branches and creates a merge commit preserving the full history. git rebase moves or combines commits to create a linear, cleaner history but rewrites commit hashes.',
'medium'),

('Software Engineering',
'Which of the following is NOT a characteristic of microservices architecture?',
'["Independent deployment", "Centralized data storage", "Technology diversity", "Loose coupling"]',
'B',
'Microservices use decentralized, per-service data storage (each service owns its database). Centralized data storage is a characteristic of monolithic architecture, not microservices.',
'hard'),

('Software Engineering',
'What is a deadlock in concurrent programming?',
'["A program that runs too slowly", "A situation where two or more processes wait for each other indefinitely", "When a thread crashes the program", "Memory overflow in threads"]',
'B',
'Deadlock occurs when two or more processes are stuck waiting for resources held by each other, creating a circular dependency. None can proceed, causing the system to freeze.',
'medium'),

('Software Engineering',
'What does the CAP theorem state about distributed systems?',
'["You can achieve Consistency, Availability, and Partition tolerance simultaneously", "You can only guarantee two of: Consistency, Availability, Partition tolerance", "Consistency is always more important than Availability", "Partition tolerance is optional in distributed systems"]',
'B',
'CAP theorem proves that a distributed system can only guarantee two of three: Consistency (all nodes see same data), Availability (requests always get responses), and Partition tolerance (system works despite network failures).',
'hard'),

-- ---- Data Science & ML (10 questions) ----

('Data Science & ML',
'What is the difference between supervised and unsupervised learning?',
'["Supervised uses labeled data; unsupervised uses unlabeled data", "Supervised is faster than unsupervised", "Unsupervised always uses neural networks", "There is no difference"]',
'A',
'Supervised learning trains on labeled input-output pairs (e.g., classification, regression). Unsupervised learning finds patterns in unlabeled data (e.g., clustering, dimensionality reduction).',
'easy'),

('Data Science & ML',
'Which metric is most appropriate for evaluating a model on an imbalanced classification dataset?',
'["Accuracy", "F1-Score", "Mean Squared Error", "R-squared"]',
'B',
'F1-Score (harmonic mean of Precision and Recall) is better for imbalanced datasets. Accuracy can be misleading — a model predicting only the majority class achieves high accuracy but is useless.',
'medium'),

('Data Science & ML',
'What is overfitting in machine learning?',
'["Model performs poorly on training data", "Model learns training data too well, performing poorly on new data", "Model is too simple to capture patterns", "Model trains for too few epochs"]',
'B',
'Overfitting occurs when a model memorizes the training data including noise, resulting in excellent training accuracy but poor generalization to unseen data. Solutions include regularization, dropout, and cross-validation.',
'easy'),

('Data Science & ML',
'Which algorithm is used for dimensionality reduction by projecting data onto principal components?',
'["K-Means Clustering", "Random Forest", "Principal Component Analysis (PCA)", "Gradient Boosting"]',
'C',
'PCA reduces dimensionality by finding principal components — orthogonal axes of maximum variance in the data. It projects high-dimensional data to fewer dimensions while preserving maximum information.',
'medium'),

('Data Science & ML',
'In a neural network, what is the role of the activation function?',
'["It initializes weights", "It introduces non-linearity to learn complex patterns", "It computes the loss function", "It regularizes the model"]',
'B',
'Activation functions introduce non-linearity, enabling neural networks to learn complex patterns. Without them, even deep networks would behave like linear models. Common ones: ReLU, sigmoid, tanh, softmax.',
'medium'),

('Data Science & ML',
'What does the term "gradient descent" refer to?',
'["Calculating the gradient of the loss function", "An optimization algorithm that minimizes loss by updating parameters in the direction of steepest descent", "A method to increase model accuracy", "A technique to normalize data"]',
'B',
'Gradient descent is an iterative optimization algorithm. It computes the gradient (partial derivatives) of the loss function w.r.t. model parameters and updates them in the direction that reduces loss.',
'medium'),

('Data Science & ML',
'Which Python library is primarily used for data manipulation and analysis with DataFrames?',
'["NumPy", "Matplotlib", "Pandas", "Scikit-learn"]',
'C',
'Pandas provides the DataFrame data structure for tabular data manipulation. It offers powerful tools for data cleaning, transformation, grouping, and merging. NumPy handles numerical arrays, not DataFrames.',
'easy'),

('Data Science & ML',
'What is the "curse of dimensionality"?',
'["Too many features make computation slow", "As dimensions increase, data becomes sparse making distance-based algorithms unreliable", "Models with many layers overfit more", "High-dimensional data requires more RAM"]',
'B',
'As dimensions increase, the volume of feature space grows exponentially, making data increasingly sparse. Distance metrics become unreliable, requiring exponentially more data to maintain statistical significance.',
'hard'),

('Data Science & ML',
'What is transfer learning in deep learning?',
'["Training a model from scratch on new data", "Using a pre-trained model and fine-tuning it on a new task", "Transferring data between servers", "A method of data augmentation"]',
'B',
'Transfer learning reuses a model trained on one task (e.g., ImageNet classification) as a starting point for a related task. It dramatically reduces training time and data requirements.',
'medium'),

('Data Science & ML',
'In the context of NLP, what does BERT stand for?',
'["Bidirectional Encoder Representations from Transformers", "Binary Encoded Recursive Text", "Base Encoder for Reasoning Tasks", "Batch Embedding and Recurrent Training"]',
'A',
'BERT (Bidirectional Encoder Representations from Transformers) by Google uses transformer architecture and bidirectional training to understand context from both directions in text.',
'hard'),

-- ---- Web Development (10 questions) ----

('Web Development',
'What is the difference between localStorage and sessionStorage in the browser?',
'["No difference", "localStorage persists after browser close; sessionStorage clears when tab closes", "sessionStorage has more storage capacity", "localStorage only stores strings, sessionStorage stores objects"]',
'B',
'localStorage persists data indefinitely until explicitly cleared. sessionStorage data is cleared when the browser tab or window is closed. Both store data as strings and have ~5-10MB capacity.',
'easy'),

('Web Development',
'What does CSS specificity determine?',
'["How fast CSS loads", "Which CSS rule applies when multiple rules match the same element", "The order in which HTML elements render", "Whether CSS is valid or not"]',
'B',
'CSS specificity is a weight system that determines which CSS rule takes precedence when multiple rules target the same element. Inline styles > IDs > Classes/Attributes > Elements.',
'medium'),

('Web Development',
'In React, what is the purpose of the useEffect hook?',
'["To manage component state", "To perform side effects like API calls, subscriptions after render", "To define event handlers", "To memoize expensive calculations"]',
'B',
'useEffect handles side effects in functional components: API calls, DOM manipulation, subscriptions, and timers. It runs after render by default, with optional cleanup and dependency arrays.',
'medium'),

('Web Development',
'What is the Virtual DOM in React?',
'["A database for storing component data", "A lightweight JavaScript representation of the real DOM used for efficient updates", "A server-side rendering technique", "A CSS-in-JS library"]',
'B',
'Virtual DOM is an in-memory representation of the real DOM. React compares (diffs) virtual DOMs before/after state changes and only updates the actual DOM where changes occurred, improving performance.',
'medium'),

('Web Development',
'What HTTP status code indicates a successful resource creation via POST request?',
'["200 OK", "201 Created", "204 No Content", "301 Moved Permanently"]',
'B',
'201 Created is the correct response for a successful POST that created a new resource. 200 OK is for successful GET/PUT. 204 No Content is for successful DELETE. The response should include the new resource location.',
'easy'),

('Web Development',
'What is CORS and why is it needed?',
'["A CSS framework", "A browser security mechanism preventing unauthorized cross-origin requests", "A compression algorithm for web assets", "A caching strategy for APIs"]',
'B',
'CORS (Cross-Origin Resource Sharing) is a browser security feature that blocks web pages from making requests to a different origin (domain, protocol, port) than the page was loaded from. Servers must explicitly allow cross-origin requests.',
'medium'),

('Web Development',
'What is the main advantage of server-side rendering (SSR) over client-side rendering (CSR)?',
'["SSR is easier to implement", "SSR provides better SEO and faster initial page load", "SSR requires less server resources", "SSR works without JavaScript"]',
'B',
'SSR renders HTML on the server and sends complete HTML to the browser. This improves SEO (crawlers see full content) and Time to First Contentful Paint. CSR sends minimal HTML and renders everything client-side.',
'medium'),

('Web Development',
'What does the "box model" refer to in CSS?',
'["A 3D CSS animation technique", "The rectangular boxes generated for each HTML element including margin, border, padding, content", "A CSS Grid layout system", "A responsive design breakpoint system"]',
'B',
'Every HTML element is a rectangular box with four layers: content (innermost), padding (space around content), border (around padding), and margin (space outside border). The box model determines element sizing and spacing.',
'easy'),

('Web Development',
'What is the purpose of webpack in modern web development?',
'["A CSS preprocessor", "A module bundler that packages JavaScript modules and assets into bundles", "A testing framework", "A state management library"]',
'B',
'Webpack is a module bundler. It takes JavaScript modules with dependencies and generates optimized static assets (bundles). It also handles code splitting, tree shaking, and transforming assets like CSS, images.',
'medium'),

('Web Development',
'Which Next.js feature allows you to generate static HTML at build time for better performance?',
'["Server-Side Rendering (SSR)", "Static Site Generation (SSG)", "Client-Side Rendering (CSR)", "Incremental Static Regeneration only"]',
'B',
'Static Site Generation (SSG) in Next.js pre-renders pages at build time using getStaticProps. The HTML is generated once and served as static files from CDN, resulting in excellent performance.',
'medium'),

-- ---- DevOps & Cloud (10 questions) ----

('DevOps & Cloud',
'What is the main difference between Docker containers and virtual machines?',
'["No difference", "Containers share the host OS kernel and are more lightweight; VMs include a full OS", "VMs are always faster than containers", "Containers cannot run on Linux"]',
'B',
'Docker containers share the host OS kernel and only include app dependencies, making them lightweight (MBs, start in seconds). VMs include a full OS image (GBs, take minutes to start) with hardware virtualization.',
'medium'),

('DevOps & Cloud',
'What does Kubernetes do?',
'["A version control system", "Orchestrates containerized applications across a cluster of machines", "A CI/CD pipeline tool", "A cloud provider"]',
'B',
'Kubernetes (K8s) is a container orchestration platform. It automates deployment, scaling, load balancing, self-healing, and management of containerized applications across clusters.',
'medium'),

('DevOps & Cloud',
'What is Infrastructure as Code (IaC)?',
'["Writing application code in the cloud", "Managing infrastructure through machine-readable configuration files instead of manual processes", "A type of cloud pricing model", "Automated testing of infrastructure"]',
'B',
'IaC manages and provisions infrastructure through code (e.g., Terraform, Ansible, CloudFormation). It enables version control, repeatability, automation, and consistency across environments.',
'medium'),

('DevOps & Cloud',
'Which AWS service would you use to run containerized applications without managing servers?',
'["EC2", "ECS Fargate", "S3", "Route 53"]',
'B',
'AWS ECS Fargate is a serverless compute engine for containers. You define CPU and memory, and Fargate provisions and manages the underlying infrastructure automatically — no EC2 instances to manage.',
'medium'),

('DevOps & Cloud',
'What is the purpose of a CI/CD pipeline?',
'["To store code in repositories", "To automate building, testing, and deploying code changes continuously", "To monitor application performance", "To manage database migrations"]',
'B',
'CI/CD (Continuous Integration/Continuous Deployment) automates the software delivery process: code changes trigger automated builds, tests, and deployments, reducing manual effort and catching bugs early.',
'easy'),

('DevOps & Cloud',
'What does "horizontal scaling" mean?',
'["Increasing CPU and RAM of existing servers", "Adding more server instances to distribute load", "Scaling the database storage", "Increasing network bandwidth"]',
'B',
'Horizontal scaling (scaling out) adds more instances/nodes to distribute load across multiple servers. It contrasts with vertical scaling (scaling up) which increases resources on existing servers.',
'easy'),

('DevOps & Cloud',
'In Terraform, what does terraform plan do?',
'["Applies infrastructure changes immediately", "Shows a preview of changes that would be made without actually applying them", "Destroys existing infrastructure", "Initializes Terraform providers"]',
'B',
'terraform plan creates an execution plan showing what changes Terraform will make to infrastructure. It compares the desired state (config files) with the current state and shows additions, changes, and deletions.',
'medium'),

('DevOps & Cloud',
'What is a load balancer and why is it used?',
'["A tool to compress files", "Distributes incoming traffic across multiple servers to ensure availability and performance", "A database optimization technique", "A type of firewall"]',
'B',
'A load balancer distributes incoming network traffic across multiple backend servers. This prevents any single server from becoming overloaded, improves availability, enables zero-downtime deployments.',
'easy'),

('DevOps & Cloud',
'What is the difference between blue-green deployment and canary deployment?',
'["No difference", "Blue-green switches all traffic at once; canary gradually routes a percentage of traffic to new version", "Canary is only for frontend applications", "Blue-green requires kubernetes"]',
'B',
'Blue-green deployment maintains two identical environments and switches traffic completely from old (blue) to new (green). Canary deployment gradually routes increasing percentages of traffic to the new version for risk reduction.',
'hard'),

('DevOps & Cloud',
'Which tool is used to monitor application metrics, logs, and traces in a distributed system?',
'["Git", "Prometheus + Grafana", "Nginx", "Redis"]',
'B',
'Prometheus collects metrics from services, and Grafana visualizes them on dashboards. Together with tools like Jaeger (tracing) and ELK Stack (logging), they form observability stacks for distributed systems.',
'medium'),

-- ---- UI/UX Design (10 questions) ----

('UI/UX Design',
'What is the difference between UX and UI design?',
'["They are the same thing", "UX focuses on overall user experience and usability; UI focuses on visual design and interface elements", "UI is more important than UX", "UX is only for mobile apps"]',
'A',
'UX (User Experience) design focuses on the overall experience, usability, user research, and information architecture. UI (User Interface) design focuses on visual elements: colors, typography, icons, and layout.',
'easy'),

('UI/UX Design',
'What is a wireframe in the design process?',
'["A high-fidelity visual design", "A low-fidelity skeletal blueprint showing structure and layout without visual details", "A prototype with full interactivity", "A user persona document"]',
'B',
'Wireframes are low-fidelity visual blueprints showing the structure, layout, and information hierarchy of a design. They use simple shapes without color, typography, or imagery to focus on layout and flow.',
'easy'),

('UI/UX Design',
'What does "Fitts Law" predict in UI design?',
'["User satisfaction with design", "The time to reach a target is a function of distance to and size of the target", "How fast a page loads", "The number of clicks to complete a task"]',
'B',
'Fitts Law states that the time to acquire a target is a function of the distance to and size of the target. In UI, this means buttons should be large enough and positioned close to where users expect them.',
'hard'),

('UI/UX Design',
'What is a design system?',
'["A set of design tools", "A collection of reusable components, design tokens, and guidelines ensuring consistent design across products", "A mood board for visual inspiration", "A project management methodology"]',
'B',
'A design system is a collection of reusable components (buttons, forms, cards), design tokens (colors, typography, spacing), patterns, and documentation that creates consistent, efficient product design at scale.',
'medium'),

('UI/UX Design',
'What accessibility principle is described by WCAG?',
'["Web Content Accessibility Guidelines providing standards for making content accessible to people with disabilities", "A wireframing standard", "A color palette selection guide", "A responsive design framework"]',
'A',
'WCAG (Web Content Accessibility Guidelines) provides standards for making web content accessible to people with disabilities. It defines criteria across Perceivable, Operable, Understandable, and Robust (POUR) principles.',
'medium'),

('UI/UX Design',
'What is the "F-pattern" in UX reading patterns?',
'["Font selection methodology", "Users scan web pages in an F-shaped pattern: two horizontal stripes then a vertical stripe on the left", "A layout grid system", "A font pairing technique"]',
'B',
'Eye-tracking studies show users read web pages in an F-pattern: first horizontally across the top, then a second horizontal scan lower down, then vertically down the left side. Content should be designed with this in mind.',
'medium'),

('UI/UX Design',
'What is the purpose of user personas in UX design?',
'["To create visual mockups", "To represent fictional but data-driven archetypes of target users to guide design decisions", "To document technical requirements", "To test the final product"]',
'B',
'User personas are fictional characters created based on user research representing different user types. They help designers empathize with users, make informed decisions, and ensure the product meets real user needs.',
'easy'),

('UI/UX Design',
'In color theory, what are complementary colors?',
'["Colors that look similar", "Colors directly opposite each other on the color wheel that create high contrast", "Colors in the same color family", "Colors with the same brightness"]',
'B',
'Complementary colors sit directly opposite each other on the color wheel (e.g., red-green, blue-orange). They create high contrast and visual tension, useful for call-to-action buttons and emphasis.',
'easy'),

('UI/UX Design',
'What is "progressive disclosure" in UI design?',
'["Loading content progressively", "Showing only necessary information initially and revealing more detail as users need it", "A type of animation", "An accessibility feature"]',
'B',
'Progressive disclosure reduces cognitive load by presenting only essential information initially and revealing more detail on demand. It keeps interfaces clean while making advanced features available.',
'medium'),

('UI/UX Design',
'What is A/B testing in UX?',
'["Testing a design with two different devices", "Comparing two versions of a design by showing each to different user groups and measuring which performs better", "Testing accessibility compliance", "Comparing desktop vs mobile designs"]',
'B',
'A/B testing (split testing) shows version A to one group and version B to another, then measures which achieves better outcomes (clicks, conversions, engagement). It provides data-driven validation of design decisions.',
'medium'),

-- ---- Cybersecurity (10 questions) ----

('Cybersecurity',
'What is SQL Injection and how can it be prevented?',
'["A method to speed up database queries", "An attack that injects malicious SQL into queries; prevented with parameterized queries/prepared statements", "A database backup technique", "A type of encryption"]',
'B',
'SQL injection manipulates database queries by injecting malicious SQL code through user inputs. Prevention: use parameterized queries/prepared statements, input validation, ORM frameworks, and principle of least privilege.',
'medium'),

('Cybersecurity',
'What is the purpose of a firewall?',
'["To encrypt data in transit", "To monitor and control incoming/outgoing network traffic based on security rules", "To scan for malware", "To manage user passwords"]',
'B',
'Firewalls filter network traffic based on predefined security rules. They can block unauthorized access, restrict outbound connections, and protect networks from malicious traffic.',
'easy'),

('Cybersecurity',
'What does "man-in-the-middle" (MITM) attack involve?',
'["Physically accessing a server", "An attacker secretly intercepts and potentially alters communication between two parties", "Overwhelming a server with requests", "Cracking encryption keys"]',
'B',
'MITM attacks occur when an attacker secretly positions themselves between two communicating parties, intercepting and potentially modifying messages. Prevention: HTTPS/TLS, certificate pinning, VPNs.',
'medium'),

('Cybersecurity',
'What is two-factor authentication (2FA)?',
'["Using two passwords", "Security requiring two distinct verification factors: something you know and something you have/are", "Encrypting data twice", "Having two admin accounts"]',
'B',
'2FA adds a second verification layer beyond passwords: something you know (password), something you have (OTP, hardware token), or something you are (biometrics). Even if password is stolen, account remains secure.',
'easy'),

('Cybersecurity',
'What is a DDoS attack?',
'["A type of phishing email", "Distributed Denial of Service: overwhelming a server with traffic from multiple sources to make it unavailable", "A malware that encrypts files", "A social engineering attack"]',
'B',
'DDoS attacks use multiple compromised systems (botnet) to flood a target with traffic, exhausting resources and making services unavailable. Mitigation includes CDN, rate limiting, traffic scrubbing services.',
'easy'),

('Cybersecurity',
'What is the OWASP Top 10?',
'["A list of top 10 cybersecurity companies", "A regularly updated list of the 10 most critical web application security risks", "A set of encryption standards", "A firewall configuration guide"]',
'B',
'OWASP Top 10 is a standard awareness document for web application security risks. It includes Injection, Broken Auth, XSS, Insecure Deserialization, and others. It guides developers on security best practices.',
'medium'),

('Cybersecurity',
'What is the difference between symmetric and asymmetric encryption?',
'["No difference", "Symmetric uses the same key for encryption/decryption; asymmetric uses a public-private key pair", "Asymmetric is always faster", "Symmetric only works for small data"]',
'B',
'Symmetric encryption uses one shared key (fast, used for bulk data: AES). Asymmetric encryption uses a public key to encrypt and private key to decrypt (slower, used for key exchange: RSA). HTTPS uses both.',
'medium'),

('Cybersecurity',
'What is penetration testing?',
'["Testing application performance under load", "Authorized simulated cyberattacks to identify security vulnerabilities before malicious hackers do", "Testing firewall rules", "Scanning for outdated software"]',
'B',
'Penetration testing (pen testing/ethical hacking) involves authorized security professionals attempting to breach systems using real-world attack techniques to identify and report vulnerabilities before malicious actors exploit them.',
'medium'),

('Cybersecurity',
'What does XSS (Cross-Site Scripting) allow an attacker to do?',
'["Access server databases", "Inject malicious scripts into web pages viewed by other users, potentially stealing cookies or session tokens", "Crash web servers", "Intercept network traffic"]',
'B',
'XSS attacks inject malicious JavaScript into web pages. When other users view the page, the script executes in their browser, potentially stealing session cookies, redirecting users, or performing actions on their behalf.',
'medium'),

('Cybersecurity',
'What is the principle of "least privilege" in security?',
'["Giving users minimal UI access", "Users and systems should have only the minimum access rights needed to perform their functions", "Encrypting sensitive data", "Using simple passwords"]',
'B',
'Principle of Least Privilege limits access rights for users, accounts, and computing processes to only those required for legitimate tasks. It reduces attack surface and limits damage if credentials are compromised.',
'medium'),

-- ---- Digital Marketing (10 questions) ----

('Digital Marketing',
'What does SEO stand for and what is its primary goal?',
'["Social Engagement Optimization", "Search Engine Optimization: improving website visibility in organic search results", "Site Engagement Operations", "Structured Email Outreach"]',
'B',
'SEO (Search Engine Optimization) is the practice of optimizing web content to rank higher in search engine results pages (SERPs). The goal is to increase organic (non-paid) traffic from search engines.',
'easy'),

('Digital Marketing',
'What is the difference between CTR and Conversion Rate in digital marketing?',
'["They are the same metric", "CTR measures clicks per impression; Conversion Rate measures desired actions per total visitors", "CTR is for email, Conversion Rate is for ads", "Conversion Rate is always higher than CTR"]',
'B',
'CTR (Click-Through Rate) = Clicks ÷ Impressions × 100%. Conversion Rate = Conversions ÷ Total Visitors × 100%. CTR measures ad/link effectiveness; Conversion Rate measures landing page/funnel effectiveness.',
'medium'),

('Digital Marketing',
'What is remarketing/retargeting in digital advertising?',
'["Advertising to new audiences", "Showing ads to users who have previously visited your website or interacted with your content", "Email marketing to existing customers", "Social media organic posting"]',
'B',
'Remarketing targets users who have previously visited your website or app but did not convert. Using cookies or pixel tracking, ads follow these users across the web, increasing brand recall and conversion rates.',
'medium'),

('Digital Marketing',
'What does "content marketing" focus on?',
'["Paid advertising campaigns", "Creating and distributing valuable, relevant content to attract and retain a target audience", "SEO keyword stuffing", "Email list purchasing"]',
'B',
'Content marketing creates valuable content (blogs, videos, infographics, podcasts) that attracts and engages the target audience. Unlike advertising, it builds trust and expertise to drive profitable customer action.',
'easy'),

('Digital Marketing',
'What is the difference between Google Ads Search and Display campaigns?',
'["No difference", "Search shows text ads on Google search results; Display shows visual ads across websites in Google Display Network", "Display ads are more expensive", "Search only works for local businesses"]',
'B',
'Search campaigns show text ads to users actively searching for relevant keywords (high intent). Display campaigns show visual/banner ads across millions of websites to build awareness (broader reach, lower intent).',
'medium');

-- ---- Product Management (5 questions) ----
INSERT INTO assessment_questions (domain, question, options, correct_answer, explanation, difficulty) VALUES

('Product Management',
'What is a Product Roadmap?',
'["A technical architecture document", "A high-level visual summary that maps out the vision, direction, priorities, and progress of a product over time", "A sprint planning document", "A bug tracking system"]',
'B',
'A product roadmap communicates the strategic direction and planned evolution of a product. It aligns stakeholders, prioritizes features, and shows how the product will achieve business and user goals.',
'easy'),

('Product Management',
'What framework is used to prioritize product features?',
'["SWOT Analysis", "RICE Score (Reach, Impact, Confidence, Effort)", "PEST Analysis", "Porter''s Five Forces"]',
'B',
'RICE scoring helps prioritize features: Reach (how many users affected), Impact (how much it affects them), Confidence (certainty of estimates), Effort (person-months needed). Higher RICE score = higher priority.',
'medium'),

('Product Management',
'What are OKRs in product management?',
'["Operational Key Resources", "Objectives and Key Results: a goal-setting framework linking objectives to measurable outcomes", "Organized Knowledge Repositories", "Onboarding and Knowledge Reviews"]',
'B',
'OKRs (Objectives and Key Results) is a goal-setting framework. Objectives are inspiring, qualitative goals. Key Results are specific, measurable metrics that define success. Used by Google, Intel, and many tech companies.',
'medium'),

('Product Management',
'What is the difference between a product vision and product strategy?',
'["They are the same", "Vision is the long-term aspirational goal; strategy is the plan of how to achieve that vision", "Strategy is more important than vision", "Vision is only for B2C products"]',
'B',
'Product vision defines the long-term aspirational end state — what you want to achieve. Product strategy defines how you will get there: target market, value proposition, competitive differentiation, and key initiatives.',
'medium'),

('Product Management',
'What is "user story" in agile product development?',
'["A customer testimonial", "A short description of a feature from the end user''s perspective: As a [user], I want [feature] so that [benefit]", "A technical specification document", "A product marketing message"]',
'B',
'User stories capture requirements from the user''s perspective using the format: "As a [type of user], I want [some goal] so that [some reason]." They keep development focused on user value rather than technical details.',
'easy');

-- ---- Finance & FinTech (5 questions) ----
INSERT INTO assessment_questions (domain, question, options, correct_answer, explanation, difficulty) VALUES

('Finance & FinTech',
'What is the time value of money?',
'["Money loses value over time due to inflation only", "A rupee today is worth more than a rupee in the future due to its earning potential", "The face value printed on currency", "How long money stays in circulation"]',
'B',
'Time value of money states that money available now is worth more than the same amount in the future because of its earning potential (investment returns) and inflation. It''s the foundation of financial analysis.',
'medium'),

('Finance & FinTech',
'What does NPV (Net Present Value) indicate?',
'["The current stock price", "The difference between the present value of cash inflows and outflows, indicating investment profitability", "Net profit after tax", "The nominal value of assets"]',
'B',
'NPV calculates whether an investment creates value by discounting future cash flows to present value and subtracting initial investment. Positive NPV = value-creating investment; Negative NPV = value-destroying.',
'hard'),

('Finance & FinTech',
'What is UPI in the Indian FinTech context?',
'["Universal Payment Interface", "Unified Payments Interface: a real-time payment system enabling instant bank transfers via mobile", "Urban Payment Integration", "United Purchase Instrument"]',
'B',
'UPI (Unified Payments Interface) developed by NPCI enables instant real-time bank-to-bank transfers via mobile phones. It''s the backbone of Indian digital payments ecosystem, processing billions of transactions monthly.',
'easy'),

('Finance & FinTech',
'What is a mutual fund?',
'["A type of bank account", "An investment vehicle pooling money from multiple investors to invest in diversified securities managed by professional fund managers", "A government savings scheme", "A fixed deposit product"]',
'B',
'Mutual funds pool money from many investors and invest in diversified portfolios of stocks, bonds, or other securities. Professional fund managers handle investment decisions. NAV determines per-unit value.',
'easy'),

('Finance & FinTech',
'What does SEBI regulate in India?',
'["Banking and lending", "Securities and Exchange Board of India regulates the securities market, mutual funds, and investor protection", "Insurance sector", "Cryptocurrency trading"]',
'B',
'SEBI (Securities and Exchange Board of India) is the regulatory body for India''s securities market. It regulates stock exchanges, brokers, mutual funds, portfolio managers, and ensures investor protection.',
'medium');

-- ============================================================
-- INTERNSHIP LISTINGS (50+ realistic Indian internships)
-- ============================================================

INSERT INTO internships (title, company, location, type, salary_range, description, skills_required, apply_url, is_remote, is_active, domain, duration, experience_level, deadline) VALUES

-- Bangalore Tech Companies
('Software Development Intern', 'Infosys', 'Bangalore, Karnataka', 'on-site', '₹15,000-25,000/month', 
'Join Infosys as a Software Development Intern and work on enterprise-grade applications. You will collaborate with senior engineers on projects involving Java, microservices, and cloud platforms. This internship provides exposure to real client projects in banking, retail, and healthcare domains. You will participate in agile sprints, code reviews, and technical design discussions.',
ARRAY['Java', 'Spring Boot', 'SQL', 'Git', 'REST APIs'], 'https://infosys.com/careers', FALSE, TRUE, 'Software Engineering', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '60 days'),

('Data Science Intern', 'Wipro', 'Bangalore, Karnataka', 'hybrid', '₹20,000-30,000/month',
'Wipro''s Data Science Intern role involves building ML models for enterprise clients across manufacturing, BFSI, and retail sectors. You will work with large datasets, implement predictive models, and present insights to stakeholders. The role includes data preprocessing, EDA, model training, and deployment using Python and cloud platforms.',
ARRAY['Python', 'Machine Learning', 'Pandas', 'Scikit-learn', 'SQL'], 'https://wipro.com/careers', FALSE, TRUE, 'Data Science & ML', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '45 days'),

('Frontend Engineering Intern', 'Razorpay', 'Bangalore, Karnataka', 'hybrid', '₹30,000-50,000/month',
'Build the future of payments at Razorpay! As a Frontend Intern, you will work on Razorpay''s payment dashboard, checkout flows, and internal tools used by millions of businesses. You will work with React, TypeScript, and design systems. Expect to ship production code from day one with mentorship from senior engineers.',
ARRAY['React', 'TypeScript', 'JavaScript', 'CSS', 'Git'], 'https://razorpay.com/jobs', FALSE, TRUE, 'Web Development', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '30 days'),

('Backend Engineering Intern', 'Zepto', 'Bangalore, Karnataka', 'on-site', '₹35,000-55,000/month',
'Zepto is building the world''s fastest delivery platform! As a Backend Intern, work on high-throughput microservices handling thousands of orders per minute. You will build APIs, optimize database queries, and work on real-time inventory management systems. Join a young, fast-moving team tackling India''s quick-commerce revolution.',
ARRAY['Python', 'Go', 'Microservices', 'PostgreSQL', 'Redis', 'Kafka'], 'https://zepto.com/jobs', FALSE, TRUE, 'Software Engineering', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '21 days'),

('ML Research Intern', 'Google India', 'Bangalore, Karnataka', 'on-site', '₹60,000-80,000/month',
'Join Google''s AI/ML team in Bangalore and work on cutting-edge research in natural language processing, computer vision, or recommendation systems. You will implement research papers, run experiments, and contribute to Google''s production ML systems. PhD or strong ML background preferred but exceptional undergrads will be considered.',
ARRAY['Python', 'TensorFlow', 'PyTorch', 'Machine Learning', 'Deep Learning', 'Research'], 'https://careers.google.com', FALSE, TRUE, 'Data Science & ML', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '15 days'),

('Product Design Intern', 'CRED', 'Bangalore, Karnataka', 'hybrid', '₹25,000-40,000/month',
'CRED is building India''s most design-forward fintech app. As a Product Design Intern, you will work on the CRED app used by millions of credit card users. You will design user flows, create high-fidelity mockups, conduct usability tests, and collaborate with product managers and engineers. CRED is known for exceptional design quality.',
ARRAY['Figma', 'User Research', 'Prototyping', 'UI Design', 'Design Systems'], 'https://cred.club/careers', FALSE, TRUE, 'UI/UX Design', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '40 days'),

('DevOps Intern', 'PhonePe', 'Bangalore, Karnataka', 'hybrid', '₹25,000-40,000/month',
'PhonePe processes millions of UPI transactions daily. As a DevOps Intern, you will work on CI/CD pipelines, Kubernetes clusters, and monitoring systems that keep India''s payment infrastructure running. You will automate deployments, improve observability, and work on infrastructure-as-code with Terraform and Ansible.',
ARRAY['Docker', 'Kubernetes', 'AWS', 'Terraform', 'Linux', 'CI/CD', 'Python'], 'https://phonepe.com/careers', FALSE, TRUE, 'DevOps & Cloud', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '35 days'),

('Android Development Intern', 'Flipkart', 'Bangalore, Karnataka', 'on-site', '₹30,000-45,000/month',
'Flipkart''s Android app is used by 100M+ Indians. As an Android Intern, you will build features for the Flipkart app, implement Material Design components, optimize app performance, and work on A/B testing frameworks. You will be mentored by engineers who build at massive scale for diverse device capabilities.',
ARRAY['Kotlin', 'Android', 'Jetpack Compose', 'MVVM', 'REST APIs', 'Git'], 'https://flipkart.com/careers', FALSE, TRUE, 'Mobile Development', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '50 days'),

('Cybersecurity Intern', 'Zscaler', 'Bangalore, Karnataka', 'hybrid', '₹25,000-35,000/month',
'Join Zscaler''s security team to protect enterprise cloud environments. As a Security Intern, you will work on threat intelligence, vulnerability assessments, and security automation. You will analyze security logs, help build SIEM dashboards, and participate in incident response exercises. Exposure to zero-trust security architecture.',
ARRAY['Network Security', 'Python', 'SIEM', 'Linux', 'Threat Analysis', 'Ethical Hacking'], 'https://zscaler.com/careers', FALSE, TRUE, 'Cybersecurity', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '28 days'),

-- Mumbai Companies
('Investment Banking Intern', 'Goldman Sachs', 'Mumbai, Maharashtra', 'on-site', '₹50,000-70,000/month',
'Goldman Sachs Mumbai offers a 10-week summer internship in Investment Banking. You will work on live M&A transactions, ECM deals, and financial modeling projects. Interns receive structured training, senior mentorship, and return offer consideration. The program covers valuation, deal structuring, and client presentations.',
ARRAY['Financial Modeling', 'Excel', 'Valuation', 'PowerPoint', 'Accounting'], 'https://goldmansachs.com/careers', FALSE, TRUE, 'Finance & FinTech', '10 weeks', 'fresher', CURRENT_TIMESTAMP + INTERVAL '20 days'),

('Fullstack Development Intern', 'Tata Consultancy Services (TCS)', 'Mumbai, Maharashtra', 'hybrid', '₹15,000-25,000/month',
'TCS Digital Intern Program offers hands-on experience on digital transformation projects. As a Fullstack Intern, you will build web applications for TCS clients in BFSI, retail, and manufacturing sectors. Work with React, Node.js, and cloud platforms while learning enterprise software delivery methodologies.',
ARRAY['React', 'Node.js', 'JavaScript', 'SQL', 'Git', 'REST APIs'], 'https://tcs.com/careers', FALSE, TRUE, 'Web Development', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '55 days'),

('Digital Marketing Intern', 'Nykaa', 'Mumbai, Maharashtra', 'hybrid', '₹15,000-25,000/month',
'Nykaa is India''s leading beauty and fashion e-commerce platform. As a Digital Marketing Intern, you will manage social media campaigns, work on SEO optimization, analyze campaign performance, and assist with influencer marketing programs. You will gain hands-on experience with Meta Ads, Google Ads, and marketing analytics tools.',
ARRAY['SEO', 'Social Media Marketing', 'Google Analytics', 'Content Marketing', 'Excel'], 'https://nykaa.com/careers', FALSE, TRUE, 'Digital Marketing', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '42 days'),

('Business Analyst Intern', 'McKinsey & Company', 'Mumbai, Maharashtra', 'on-site', '₹40,000-60,000/month',
'McKinsey''s Summer Business Analyst Internship is one of India''s most competitive programs. You will work on real client engagements across strategy, operations, and digital transformation. Interns conduct market research, build financial models, create client presentations, and participate in client meetings.',
ARRAY['Excel', 'PowerPoint', 'Data Analysis', 'Problem Solving', 'Communication'], 'https://mckinsey.com/careers', FALSE, TRUE, 'Business Analytics', '10 weeks', 'fresher', CURRENT_TIMESTAMP + INTERVAL '18 days'),

('iOS Development Intern', 'Dream11', 'Mumbai, Maharashtra', 'hybrid', '₹30,000-50,000/month',
'Dream11 is India''s #1 fantasy sports platform with 100M+ users. As an iOS Intern, build features for the Dream11 app handling massive concurrent traffic during IPL and cricket matches. Work on Swift, SwiftUI, and performance optimization for a high-stakes, high-traffic sports gaming application.',
ARRAY['Swift', 'SwiftUI', 'iOS', 'Xcode', 'REST APIs', 'Git'], 'https://dream11.com/careers', FALSE, TRUE, 'Mobile Development', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '33 days'),

('HR Intern', 'HDFC Bank', 'Mumbai, Maharashtra', 'on-site', '₹15,000-20,000/month',
'Join HDFC Bank''s HR team and gain experience in talent acquisition, employee engagement, and HR operations at one of India''s largest private banks. You will assist in campus recruitment drives, onboarding processes, HR analytics, and learning & development programs for 170,000+ employees.',
ARRAY['HR Operations', 'Recruitment', 'Excel', 'Communication', 'HRMS'], 'https://hdfcbank.com/careers', FALSE, TRUE, 'Human Resources', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '47 days'),

-- Delhi/NCR Companies
('Product Management Intern', 'Paytm', 'Noida, Uttar Pradesh', 'hybrid', '₹25,000-40,000/month',
'Paytm is India''s leading payments and financial services company. As a PM Intern, you will own a feature from ideation to launch. Work with engineering, design, and marketing teams to define user stories, analyze data, prioritize requirements, and measure feature performance. Exposure to payments, banking, and financial products.',
ARRAY['Product Thinking', 'SQL', 'Excel', 'Wireframing', 'Agile', 'Communication'], 'https://paytm.com/careers', FALSE, TRUE, 'Product Management', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '38 days'),

('Data Analytics Intern', 'InMobi', 'Bangalore, Karnataka', 'hybrid', '₹20,000-35,000/month',
'InMobi is a leading mobile advertising platform. As a Data Analytics Intern, analyze advertising campaign performance data, build dashboards, identify optimization opportunities, and present insights to clients and internal teams. Work with SQL, Python, and Tableau to drive data-informed advertising strategies.',
ARRAY['SQL', 'Python', 'Tableau', 'Data Visualization', 'Excel', 'Statistics'], 'https://inmobi.com/careers', FALSE, TRUE, 'Business Analytics', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '26 days'),

('UI/UX Design Intern', 'Meesho', 'Bangalore, Karnataka', 'hybrid', '₹20,000-35,000/month',
'Meesho is India''s fastest-growing social commerce platform serving Tier 2 and Tier 3 India. As a Design Intern, create accessible, intuitive experiences for first-time internet users. Conduct user research in regional markets, design in multiple languages, and test with target demographics. High-impact design work for Bharat.',
ARRAY['Figma', 'User Research', 'Prototyping', 'Visual Design', 'Usability Testing'], 'https://meesho.com/careers', FALSE, TRUE, 'UI/UX Design', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '32 days'),

('Cloud Engineering Intern', 'Microsoft India', 'Hyderabad, Telangana', 'hybrid', '₹50,000-70,000/month',
'Microsoft India''s Cloud Engineering team works on Azure infrastructure, developer tools, and enterprise cloud solutions. As an intern, contribute to Azure services used by millions globally. Work on distributed systems, cloud-native applications, and developer platforms. World-class mentorship and possibility of full-time return offer.',
ARRAY['Azure', 'C#', '.NET', 'Python', 'Distributed Systems', 'Cloud Computing'], 'https://careers.microsoft.com', FALSE, TRUE, 'DevOps & Cloud', '3 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '22 days'),

('Blockchain Developer Intern', 'Polygon (Matic)', 'Remote/Mumbai', 'remote', '₹40,000-60,000/month',
'Polygon is building Ethereum''s scaling solutions. As a Blockchain Intern, develop smart contracts, build DeFi protocols, and contribute to Polygon''s ecosystem tools. This is a fully remote role with global team collaboration. You will work in Solidity, Web3.js, and Rust, contributing to actual deployed blockchain infrastructure.',
ARRAY['Solidity', 'Ethereum', 'Web3.js', 'Smart Contracts', 'JavaScript', 'DeFi'], 'https://polygon.technology/careers', TRUE, TRUE, 'Blockchain & Web3', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '45 days'),

-- Hyderabad Companies
('Full Stack Intern', 'Amazon India', 'Hyderabad, Telangana', 'on-site', '₹60,000-80,000/month',
'Amazon''s SDE Internship is among the most prestigious in India. Work on real Amazon products used by millions of customers globally. Interns are treated as full engineers — designing, building, and deploying production features. Strong focus on coding best practices, system design, and working backwards from customer needs.',
ARRAY['Java', 'Python', 'System Design', 'Algorithms', 'Data Structures', 'AWS'], 'https://amazon.jobs', FALSE, TRUE, 'Software Engineering', '2-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '14 days'),

('Data Engineering Intern', 'Myntra', 'Bangalore, Karnataka', 'hybrid', '₹25,000-40,000/month',
'Myntra is India''s leading fashion e-commerce platform. As a Data Engineering Intern, build data pipelines, work on the data lake architecture, and enable analytics for fashion trend prediction, inventory optimization, and personalization. Work with Spark, Airflow, and cloud data warehousing technologies.',
ARRAY['Python', 'Apache Spark', 'Airflow', 'SQL', 'BigQuery', 'ETL'], 'https://myntra.com/careers', FALSE, TRUE, 'Data Science & ML', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '37 days'),

('Security Research Intern', 'Indian School of Ethical Hacking', 'Kolkata, West Bengal', 'hybrid', '₹10,000-20,000/month',
'Learn and practice ethical hacking, vulnerability assessment, and security research. Work on CTF challenges, penetration testing labs, and real-world security projects. Gain industry certifications (CEH, CompTIA Security+) and build a portfolio of security research work. Great starting point for cybersecurity career.',
ARRAY['Ethical Hacking', 'Kali Linux', 'Networking', 'Python', 'OWASP', 'CTF'], 'https://isoeh.com', FALSE, TRUE, 'Cybersecurity', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '60 days'),

('Content Writing Intern', 'Vedantu', 'Bangalore, Karnataka', 'remote', '₹8,000-15,000/month',
'Create educational content for Vedantu''s online learning platform. Write blog articles, lesson scripts, study guides, and marketing copy. Research complex topics and explain them clearly for students from Class 6 to Class 12. Work with subject matter experts and the marketing team to create engaging educational content.',
ARRAY['Content Writing', 'Research', 'SEO', 'Editing', 'Communication'], 'https://vedantu.com/careers', TRUE, TRUE, 'Content & Copywriting', '2-3 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '50 days'),

('Operations Intern', 'BigBasket', 'Bangalore, Karnataka', 'on-site', '₹15,000-20,000/month',
'BigBasket is India''s largest online grocery retailer. As an Operations Intern, work on supply chain optimization, warehouse management, last-mile delivery efficiency, and vendor management. Use data analytics to identify inefficiencies and propose solutions. Gain hands-on experience in grocery e-commerce operations.',
ARRAY['Excel', 'SQL', 'Supply Chain', 'Data Analysis', 'Operations Management'], 'https://bigbasket.com/careers', FALSE, TRUE, 'Operations & Supply Chain', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '40 days'),

-- Pune Companies
('Machine Learning Intern', 'Persistent Systems', 'Pune, Maharashtra', 'hybrid', '₹15,000-25,000/month',
'Persistent Systems is a global digital transformation company. As an ML Intern, work on AI/ML projects for healthcare, BFSI, and software product engineering. Build NLP solutions, computer vision models, and analytics dashboards for enterprise clients. Training on latest ML technologies and cloud AI platforms.',
ARRAY['Python', 'Machine Learning', 'NLP', 'TensorFlow', 'SQL', 'Cloud'], 'https://persistent.com/careers', FALSE, TRUE, 'Data Science & ML', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '55 days'),

('React Native Intern', 'Cummins India', 'Pune, Maharashtra', 'on-site', '₹15,000-20,000/month',
'Cummins India''s digital team builds mobile applications for field engineers, dealers, and customers. As a React Native Intern, develop cross-platform mobile apps for tracking engine performance, service requests, and parts ordering. Work with IoT data and build offline-capable applications for remote locations.',
ARRAY['React Native', 'JavaScript', 'REST APIs', 'Mobile Development', 'Git'], 'https://cummins.com/careers', FALSE, TRUE, 'Mobile Development', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '44 days'),

-- Chennai Companies
('Software Testing Intern', 'Zoho Corporation', 'Chennai, Tamil Nadu', 'on-site', '₹15,000-20,000/month',
'Zoho is a global SaaS leader with 55+ products used by businesses worldwide. As a Software Testing Intern, ensure the quality of Zoho''s web and mobile applications. Learn manual and automation testing, write test cases, identify bugs, and work with JIRA for issue tracking. Zoho provides exceptional learning opportunities.',
ARRAY['Manual Testing', 'Selenium', 'Java', 'JIRA', 'SQL', 'API Testing'], 'https://zoho.com/careers', FALSE, TRUE, 'Software Engineering', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '65 days'),

('HR Analytics Intern', 'Cognizant', 'Chennai, Tamil Nadu', 'hybrid', '₹15,000-20,000/month',
'Cognizant''s HR Analytics team uses data to drive people decisions for 350,000+ employees globally. As an HR Analytics Intern, build dashboards, analyze attrition data, support workforce planning models, and create HR reports for leadership. Work with Excel, Power BI, and Python for HR data analysis.',
ARRAY['Excel', 'Power BI', 'Python', 'SQL', 'HR Analytics', 'Data Visualization'], 'https://cognizant.com/careers', FALSE, TRUE, 'Human Resources', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '42 days'),

('SEO Intern', 'Freshworks', 'Chennai, Tamil Nadu', 'remote', '₹15,000-25,000/month',
'Freshworks builds SaaS products for businesses globally. As an SEO Intern, work on organic search strategy for Freshworks'' product pages and blog. Conduct keyword research, optimize meta tags, build backlinks, analyze rankings, and create SEO-friendly content. Use tools like Ahrefs, SEMrush, and Google Search Console.',
ARRAY['SEO', 'Ahrefs', 'SEMrush', 'Content Writing', 'Google Analytics', 'HTML basics'], 'https://freshworks.com/careers', TRUE, TRUE, 'Digital Marketing', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '38 days'),

-- Remote-first roles
('Full Stack (Remote) Intern', 'HasGeek', 'Remote', 'remote', '₹20,000-30,000/month',
'HasGeek organizes India''s premier tech conferences. As a Full Stack Intern, build tools for event management, video streaming, and community platforms. Work remotely with an async-first team building open-source software. Great opportunity for self-starters who want autonomy and exposure to real-world product development.',
ARRAY['Python', 'Django', 'React', 'PostgreSQL', 'Docker', 'Git'], 'https://hasgeek.com/jobs', TRUE, TRUE, 'Web Development', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '50 days'),

('React.js Intern (Remote)', 'Springboard India', 'Remote', 'remote', '₹12,000-20,000/month',
'Springboard is an ed-tech platform helping professionals transition careers. As a React.js Intern, build features for the learning management system including course players, progress tracking, and mentor scheduling tools. Fully remote, flexible hours, and a collaborative culture focused on learner outcomes.',
ARRAY['React', 'JavaScript', 'HTML', 'CSS', 'REST APIs', 'Git'], 'https://springboard.com/careers', TRUE, TRUE, 'Web Development', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '45 days'),

('Data Analyst Intern (Remote)', 'upGrad', 'Remote', 'remote', '₹15,000-25,000/month',
'upGrad is India''s largest online higher education platform. As a Data Analyst Intern, analyze learner behavior, course completion rates, and marketing funnel performance. Build dashboards, run A/B tests, and provide insights to improve learner outcomes and business metrics. Work with SQL, Python, and Metabase.',
ARRAY['SQL', 'Python', 'Excel', 'Tableau', 'Data Analysis', 'Statistics'], 'https://upgrad.com/careers', TRUE, TRUE, 'Business Analytics', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '40 days'),

('Content Marketing Intern (Remote)', 'Unacademy', 'Remote', 'remote', '₹10,000-18,000/month',
'Unacademy is India''s largest online learning platform. As a Content Marketing Intern, create blog posts, social media content, and email newsletters for students preparing for JEE, NEET, UPSC, and other competitive exams. Research educational topics, write SEO-optimized content, and manage content calendars.',
ARRAY['Content Writing', 'SEO', 'Social Media', 'Research', 'Communication', 'Editing'], 'https://unacademy.com/careers', TRUE, TRUE, 'Content & Copywriting', '2-3 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '35 days'),

('Cybersecurity Intern (Remote)', 'Instasafe', 'Remote/Bangalore', 'remote', '₹15,000-25,000/month',
'Instasafe is a zero-trust security startup. As a Cybersecurity Intern, work on network security, VPN alternatives, and identity access management. Participate in security research, write technical documentation, and test security features. Great exposure to enterprise security products and zero-trust architecture.',
ARRAY['Network Security', 'Python', 'Zero Trust', 'Linux', 'IAM', 'Security Research'], 'https://instasafe.com/careers', TRUE, TRUE, 'Cybersecurity', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '42 days'),

-- More companies
('Quant Analyst Intern', 'ShareKhan', 'Mumbai, Maharashtra', 'on-site', '₹20,000-35,000/month',
'ShareKhan by BNP Paribas is one of India''s leading stock broking firms. As a Quant Analyst Intern, work on algorithmic trading strategies, backtesting systems, and financial data analysis. Apply statistical modeling and Python programming to real market data. Excellent exposure to financial markets and quantitative finance.',
ARRAY['Python', 'Statistics', 'Financial Modeling', 'Excel', 'SQL', 'NumPy'], 'https://sharekhan.com/careers', FALSE, TRUE, 'Finance & FinTech', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '30 days'),

('Graphic Design Intern', 'Ogilvy India', 'Mumbai, Maharashtra', 'hybrid', '₹12,000-20,000/month',
'Ogilvy is one of the world''s most creative advertising agencies. As a Graphic Design Intern, create visual assets for digital and print campaigns for top Indian and global brands. Work with the creative team on brand identity, social media graphics, presentations, and advertising materials. Build a world-class portfolio.',
ARRAY['Adobe Photoshop', 'Illustrator', 'Figma', 'Typography', 'Brand Design', 'Creativity'], 'https://ogilvy.com/careers', FALSE, TRUE, 'UI/UX Design', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '28 days'),

('Golang Backend Intern', 'Swiggy', 'Bangalore, Karnataka', 'hybrid', '₹35,000-55,000/month',
'Swiggy is India''s leading food delivery platform serving millions of hungry customers daily. As a Backend Intern, work on high-performance Go microservices handling real-time order routing, restaurant discovery, and delivery tracking. Deal with interesting distributed systems challenges at massive scale.',
ARRAY['Go', 'Microservices', 'gRPC', 'PostgreSQL', 'Redis', 'Kafka'], 'https://swiggy.com/careers', FALSE, TRUE, 'Software Engineering', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '25 days'),

('Product Analyst Intern', 'Ola', 'Bangalore, Karnataka', 'hybrid', '₹20,000-35,000/month',
'Ola is India''s ride-hailing and mobility leader. As a Product Analyst Intern, analyze driver and rider behavior, pricing models, and geographic expansion opportunities. Build data models to improve matching algorithms and driver incentive structures. Use SQL, Python, and Amplitude to drive product decisions.',
ARRAY['SQL', 'Python', 'Product Analytics', 'Excel', 'Data Visualization', 'Amplitude'], 'https://olacabs.com/careers', FALSE, TRUE, 'Product Management', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '33 days'),

('NLP Research Intern', 'Sarvam AI', 'Bangalore, Karnataka', 'hybrid', '₹30,000-50,000/month',
'Sarvam AI is building AI for India in Indian languages. As an NLP Research Intern, work on language models, speech recognition, and text-to-speech for Hindi, Tamil, Telugu, and other Indian languages. Publish research, contribute to open-source AI, and help bridge the digital language divide for 1.4 billion Indians.',
ARRAY['Python', 'PyTorch', 'NLP', 'Transformers', 'Linguistics', 'Deep Learning'], 'https://sarvam.ai', FALSE, TRUE, 'Data Science & ML', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '38 days'),

('iOS/Android Intern', 'BYJU''S', 'Bangalore, Karnataka', 'on-site', '₹15,000-25,000/month',
'BYJU''S is the world''s most valuable ed-tech company. As a Mobile Development Intern, build features for the BYJU''S app used by 150M+ students. Work on video streaming, gamification features, personalized learning paths, and offline content delivery. Mentored by experienced mobile engineers.',
ARRAY['Kotlin', 'Android', 'React Native', 'REST APIs', 'Git', 'Mobile Development'], 'https://byjus.com/careers', FALSE, TRUE, 'Mobile Development', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '45 days'),

('Terraform/AWS Intern', 'Druva', 'Pune, Maharashtra', 'hybrid', '₹25,000-40,000/month',
'Druva is a cloud data protection company protecting petabytes of enterprise data on AWS. As a DevOps Intern, work on multi-cloud infrastructure automation with Terraform, manage Kubernetes clusters, and build monitoring solutions with Prometheus and Grafana. AWS-heavy environment with real enterprise scale.',
ARRAY['AWS', 'Terraform', 'Kubernetes', 'Docker', 'Python', 'Linux'], 'https://druva.com/careers', FALSE, TRUE, 'DevOps & Cloud', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '40 days'),

('Marketing Analytics Intern', 'Urban Company', 'Gurugram, Haryana', 'hybrid', '₹15,000-25,000/month',
'Urban Company is India''s leading home services marketplace. As a Marketing Analytics Intern, measure campaign ROI, analyze customer acquisition funnels, build attribution models, and provide insights to growth teams. Work with Google Analytics, Meta Business Suite, and custom BI tools to optimize ₹100Cr+ annual ad spend.',
ARRAY['Google Analytics', 'SQL', 'Excel', 'Python', 'Marketing Analytics', 'Data Visualization'], 'https://urbancompany.com/careers', FALSE, TRUE, 'Digital Marketing', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '36 days'),

('Smart Contract Developer Intern', 'CoinDCX', 'Mumbai, Maharashtra', 'hybrid', '₹20,000-35,000/month',
'CoinDCX is India''s largest crypto exchange. As a Blockchain Intern, develop smart contracts for DeFi protocols, build Web3 integrations, and contribute to CoinDCX''s decentralized product offerings. Work with Solidity, Hardhat, and Ethereum testnets. Excellent exposure to Web3 and crypto market infrastructure.',
ARRAY['Solidity', 'Ethereum', 'Hardhat', 'Web3.js', 'JavaScript', 'DeFi'], 'https://coindcx.com/careers', FALSE, TRUE, 'Blockchain & Web3', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '30 days'),

('Scrum Master/Agile Intern', 'Capgemini India', 'Pune, Maharashtra', 'hybrid', '₹15,000-20,000/month',
'Capgemini India delivers large-scale digital transformation projects. As an Agile Intern, assist experienced Scrum Masters in running agile ceremonies, managing backlogs in JIRA, tracking sprint velocity, and facilitating retrospectives. Gain exposure to agile methodologies in enterprise IT projects.',
ARRAY['Agile', 'Scrum', 'JIRA', 'Confluence', 'Project Management', 'Communication'], 'https://capgemini.com/careers', FALSE, TRUE, 'Product Management', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '48 days'),

('Supply Chain Intern', 'Reliance Retail', 'Mumbai, Maharashtra', 'on-site', '₹15,000-25,000/month',
'Reliance Retail is India''s largest retailer with 18,000+ stores. As a Supply Chain Intern, work on inventory management, vendor coordination, demand forecasting, and logistics optimization across Reliance''s retail network. Use SAP ERP, Excel, and data analytics to improve supply chain efficiency.',
ARRAY['Supply Chain', 'SAP', 'Excel', 'Data Analysis', 'Logistics', 'Operations Management'], 'https://relianceretail.com/careers', FALSE, TRUE, 'Operations & Supply Chain', '6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '52 days'),

('Copywriting Intern', 'MakeMyTrip', 'Gurugram, Haryana', 'hybrid', '₹12,000-18,000/month',
'MakeMyTrip is India''s leading travel platform. As a Copywriting Intern, write compelling travel content, email marketing copy, push notification messages, and ad copy for domestic and international travel offers. Work with the marketing team to improve conversion rates and engagement across all communication channels.',
ARRAY['Copywriting', 'Content Writing', 'Marketing', 'SEO', 'Communication', 'Creativity'], 'https://makemytrip.com/careers', FALSE, TRUE, 'Content & Copywriting', '2-3 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '35 days'),

('Business Development Intern', 'Udaan', 'Bangalore, Karnataka', 'on-site', '₹15,000-25,000/month',
'Udaan is India''s B2B e-commerce platform serving small retailers, traders, and manufacturers. As a Business Development Intern, work on partner acquisition, negotiate deals with suppliers, analyze market opportunities, and develop growth strategies. On-ground experience in India''s B2B commerce ecosystem.',
ARRAY['Business Development', 'Excel', 'Communication', 'Market Research', 'Negotiation'], 'https://udaan.com/careers', FALSE, TRUE, 'Operations & Supply Chain', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '42 days'),

('Power BI Analyst Intern', 'Bajaj Finserv', 'Pune, Maharashtra', 'hybrid', '₹15,000-25,000/month',
'Bajaj Finserv is one of India''s largest financial services companies. As a Data Analytics Intern, build Power BI dashboards for lending, insurance, and wealth management business units. Analyze customer data, loan performance, and risk metrics to provide insights to senior management.',
ARRAY['Power BI', 'SQL', 'Excel', 'DAX', 'Data Visualization', 'Financial Analysis'], 'https://bajajfinserv.in/careers', FALSE, TRUE, 'Business Analytics', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '44 days'),

('UX Research Intern', 'Razorpay', 'Bangalore, Karnataka', 'hybrid', '₹25,000-40,000/month',
'Razorpay''s UX Research team ensures payment experiences are frictionless for millions of Indian merchants and consumers. As a UX Research Intern, conduct user interviews, run usability tests, analyze qualitative data, and present insights to product and design teams. High impact work on India''s payment infrastructure.',
ARRAY['UX Research', 'User Interviews', 'Usability Testing', 'Figma', 'Data Analysis', 'Communication'], 'https://razorpay.com/jobs', FALSE, TRUE, 'UI/UX Design', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '28 days'),

('Rust Developer Intern', 'Zerodha', 'Bangalore, Karnataka', 'hybrid', '₹30,000-50,000/month',
'Zerodha is India''s largest stock broker by active clients. As a Systems Intern, work on ultra-low-latency trading infrastructure built in Rust and Go. Work on matching engines, market data feeds, and risk management systems that process millions of orders daily. Exceptional learning for systems programming enthusiasts.',
ARRAY['Rust', 'Go', 'Linux', 'Systems Programming', 'Low Latency', 'Networking'], 'https://zerodha.com/careers', FALSE, TRUE, 'Software Engineering', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '22 days'),

('Technical Recruiter Intern', 'Accenture India', 'Bangalore, Karnataka', 'hybrid', '₹12,000-18,000/month',
'Accenture India is one of the largest employers in the country. As an HR/Technical Recruiter Intern, work on sourcing engineering candidates, screening resumes, coordinating interviews, and supporting campus recruitment programs at IITs and NITs. Gain deep understanding of tech talent acquisition.',
ARRAY['Recruitment', 'LinkedIn Recruiting', 'Excel', 'Communication', 'HR Operations', 'HRMS'], 'https://accenture.com/careers', FALSE, TRUE, 'Human Resources', '3-6 months', 'fresher', CURRENT_TIMESTAMP + INTERVAL '50 days');

-- ============================================================
-- BADGES (10 achievement badges)
-- ============================================================

INSERT INTO badges (name, description, icon, xp_reward, condition_type, condition_value) VALUES
('First Step', 'Completed your very first skill assessment on SkillBridge AI', '🎯', 50, 'assessment_count', 1),
('Knowledge Seeker', 'Completed 5 skill assessments across different domains', '📚', 150, 'assessment_count', 5),
('Assessment Master', 'Completed 10 skill assessments — a true knowledge champion', '🏆', 500, 'assessment_count', 10),
('High Achiever', 'Scored 90% or above in a skill assessment', '⭐', 200, 'assessment_score', 90),
('Resume Pro', 'Successfully uploaded and analyzed your first resume', '📄', 100, 'resume_upload', 1),
('Chat Explorer', 'Had your first conversation with the AI Career Mentor', '💬', 75, 'chat_count', 1),
('Curious Mind', 'Completed 25 AI mentor chat sessions', '🧠', 300, 'chat_count', 25),
('Consistency King', 'Maintained a 7-day daily learning streak', '🔥', 250, 'streak_days', 7),
('XP Legend', 'Earned 1000 total experience points', '💎', 100, 'xp_total', 1000),
('Overachiever', 'Earned 5 different badges — you''re on fire!', '🚀', 400, 'badge_count', 5);

-- ============================================================
-- SAMPLE USERS (5 users with profiles and XP)
-- ============================================================

-- User 1: Arjun Sharma (Software Engineering focus)
INSERT INTO users (id, email, password_hash, role, is_active, email_verified) VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'arjun.sharma@iitd.ac.in', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TIKVn.0kgJkNTBFWnP5dv6NEbCOa', 'student', TRUE, TRUE);

INSERT INTO profiles (user_id, full_name, phone, location, college, degree, graduation_year, percentage, bio, linkedin_url, github_url, skills, interests) VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'Arjun Sharma', '+91-9876543210', 'New Delhi', 'Indian Institute of Technology Delhi', 'B.Tech Computer Science', 2025, 87.5,
'Passionate software engineer with expertise in full-stack development and cloud technologies. Working on open-source projects and competitive programming.',
'https://linkedin.com/in/arjun-sharma-iitd', 'https://github.com/arjunsharma', 
ARRAY['Python', 'JavaScript', 'React', 'Node.js', 'AWS', 'Docker', 'PostgreSQL', 'System Design'],
ARRAY['Software Engineering', 'Open Source', 'Cloud Computing', 'Competitive Programming']);

INSERT INTO user_xp (user_id, total_xp, level, daily_streak, last_active) VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 1250, 5, 12, CURRENT_TIMESTAMP);

-- User 2: Priya Patel (Data Science focus)
INSERT INTO users (id, email, password_hash, role, is_active, email_verified) VALUES
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 'priya.patel@bits-pilani.ac.in', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TIKVn.0kgJkNTBFWnP5dv6NEbCOa', 'student', TRUE, TRUE);

INSERT INTO profiles (user_id, full_name, phone, location, college, degree, graduation_year, percentage, bio, linkedin_url, github_url, skills, interests) VALUES
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 'Priya Patel', '+91-9987654321', 'Pilani, Rajasthan', 'BITS Pilani', 'B.E. Computer Science', 2025, 91.2,
'Data Science enthusiast with strong math foundation. Published paper on federated learning. Aspiring ML engineer at top tech company.',
'https://linkedin.com/in/priya-patel-bits', 'https://github.com/priyapatel-ml',
ARRAY['Python', 'Machine Learning', 'TensorFlow', 'PyTorch', 'SQL', 'Statistics', 'Deep Learning', 'NLP'],
ARRAY['Data Science & ML', 'Research', 'NLP', 'Computer Vision']);

INSERT INTO user_xp (user_id, total_xp, level, daily_streak, last_active) VALUES
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 2100, 7, 24, CURRENT_TIMESTAMP);

-- User 3: Rahul Verma (Web Development + Design)
INSERT INTO users (id, email, password_hash, role, is_active, email_verified) VALUES
('c3d4e5f6-a7b8-9012-cdef-123456789012', 'rahul.verma@vit.ac.in', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TIKVn.0kgJkNTBFWnP5dv6NEbCOa', 'student', TRUE, TRUE);

INSERT INTO profiles (user_id, full_name, phone, location, college, degree, graduation_year, percentage, bio, linkedin_url, github_url, skills, interests) VALUES
('c3d4e5f6-a7b8-9012-cdef-123456789012', 'Rahul Verma', '+91-9765432109', 'Vellore, Tamil Nadu', 'VIT University', 'B.Tech Information Technology', 2024, 79.8,
'Frontend developer who loves creating beautiful user interfaces. Freelancing on Upwork while studying. Built 10+ projects with React and Next.js.',
'https://linkedin.com/in/rahul-verma-vit', 'https://github.com/rahulverma-dev',
ARRAY['React', 'Next.js', 'TypeScript', 'Tailwind CSS', 'Figma', 'JavaScript', 'UI/UX Design'],
ARRAY['Web Development', 'UI/UX Design', 'Freelancing', 'Open Source']);

INSERT INTO user_xp (user_id, total_xp, level, daily_streak, last_active) VALUES
('c3d4e5f6-a7b8-9012-cdef-123456789012', 780, 4, 5, CURRENT_TIMESTAMP - INTERVAL '1 day');

-- User 4: Ananya Singh (Finance + Analytics)
INSERT INTO users (id, email, password_hash, role, is_active, email_verified) VALUES
('d4e5f6a7-b8c9-0123-defa-234567890123', 'ananya.singh@srcc.du.ac.in', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TIKVn.0kgJkNTBFWnP5dv6NEbCOa', 'student', TRUE, TRUE);

INSERT INTO profiles (user_id, full_name, phone, location, college, degree, graduation_year, percentage, bio, linkedin_url, github_url, skills, interests) VALUES
('d4e5f6a7-b8c9-0123-defa-234567890123', 'Ananya Singh', '+91-9654321098', 'New Delhi', 'Shri Ram College of Commerce, Delhi University', 'B.Com Honours', 2024, 92.4,
'Finance and analytics enthusiast. Cleared CFA Level 1. Passionate about fintech and data-driven investment strategies. Summer intern at Motilal Oswal.',
'https://linkedin.com/in/ananya-singh-srcc', 'https://github.com/ananyasingh-fin',
ARRAY['Financial Modeling', 'Excel', 'Python', 'SQL', 'Tableau', 'Bloomberg', 'R', 'Power BI'],
ARRAY['Finance & FinTech', 'Business Analytics', 'Investment Banking', 'CFA']);

INSERT INTO user_xp (user_id, total_xp, level, daily_streak, last_active) VALUES
('d4e5f6a7-b8c9-0123-defa-234567890123', 950, 4, 8, CURRENT_TIMESTAMP);

-- User 5: Vikram Nair (DevOps + Cloud)
INSERT INTO users (id, email, password_hash, role, is_active, email_verified) VALUES
('e5f6a7b8-c9d0-1234-efab-345678901234', 'vikram.nair@nit-calicut.ac.in', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TIKVn.0kgJkNTBFWnP5dv6NEbCOa', 'student', TRUE, TRUE);

INSERT INTO profiles (user_id, full_name, phone, location, college, degree, graduation_year, percentage, bio, linkedin_url, github_url, skills, interests) VALUES
('e5f6a7b8-c9d0-1234-efab-345678901234', 'Vikram Nair', '+91-9543210987', 'Calicut, Kerala', 'National Institute of Technology Calicut', 'B.Tech Electrical Engineering', 2025, 82.1,
'DevOps engineer in making. AWS Certified Cloud Practitioner. Contributed to open-source Kubernetes operators. Passionate about infrastructure automation.',
'https://linkedin.com/in/vikram-nair-nit', 'https://github.com/vikramnair-devops',
ARRAY['AWS', 'Docker', 'Kubernetes', 'Terraform', 'Linux', 'Python', 'CI/CD', 'Ansible'],
ARRAY['DevOps & Cloud', 'Open Source', 'Infrastructure', 'Automation']);

INSERT INTO user_xp (user_id, total_xp, level, daily_streak, last_active) VALUES
('e5f6a7b8-c9d0-1234-efab-345678901234', 1680, 6, 15, CURRENT_TIMESTAMP);

-- ============================================================
-- SAMPLE ASSESSMENTS for users
-- ============================================================

INSERT INTO assessments (user_id, domain, score, total_questions, correct_answers, time_taken, completed_at) VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'Software Engineering', 85.0, 10, 8, 720, CURRENT_TIMESTAMP - INTERVAL '5 days'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'Web Development', 90.0, 10, 9, 650, CURRENT_TIMESTAMP - INTERVAL '3 days'),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 'Data Science & ML', 95.0, 10, 9, 580, CURRENT_TIMESTAMP - INTERVAL '7 days'),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 'Software Engineering', 80.0, 10, 8, 700, CURRENT_TIMESTAMP - INTERVAL '4 days'),
('c3d4e5f6-a7b8-9012-cdef-123456789012', 'Web Development', 75.0, 10, 7, 800, CURRENT_TIMESTAMP - INTERVAL '2 days'),
('c3d4e5f6-a7b8-9012-cdef-123456789012', 'UI/UX Design', 85.0, 10, 8, 690, CURRENT_TIMESTAMP - INTERVAL '6 days'),
('d4e5f6a7-b8c9-0123-defa-234567890123', 'Finance & FinTech', 92.0, 10, 9, 540, CURRENT_TIMESTAMP - INTERVAL '3 days'),
('d4e5f6a7-b8c9-0123-defa-234567890123', 'Business Analytics', 88.0, 10, 8, 600, CURRENT_TIMESTAMP - INTERVAL '8 days'),
('e5f6a7b8-c9d0-1234-efab-345678901234', 'DevOps & Cloud', 91.0, 10, 9, 620, CURRENT_TIMESTAMP - INTERVAL '1 day'),
('e5f6a7b8-c9d0-1234-efab-345678901234', 'Software Engineering', 78.0, 10, 7, 750, CURRENT_TIMESTAMP - INTERVAL '9 days');

-- ============================================================
-- SAMPLE USER BADGES
-- ============================================================

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', id, CURRENT_TIMESTAMP - INTERVAL '5 days'
FROM badges WHERE name = 'First Step';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', id, CURRENT_TIMESTAMP - INTERVAL '3 days'
FROM badges WHERE name = 'High Achiever';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'b2c3d4e5-f6a7-8901-bcde-f12345678901', id, CURRENT_TIMESTAMP - INTERVAL '7 days'
FROM badges WHERE name = 'First Step';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'b2c3d4e5-f6a7-8901-bcde-f12345678901', id, CURRENT_TIMESTAMP - INTERVAL '4 days'
FROM badges WHERE name = 'Knowledge Seeker';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'b2c3d4e5-f6a7-8901-bcde-f12345678901', id, CURRENT_TIMESTAMP - INTERVAL '4 days'
FROM badges WHERE name = 'High Achiever';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'b2c3d4e5-f6a7-8901-bcde-f12345678901', id, CURRENT_TIMESTAMP - INTERVAL '7 days'
FROM badges WHERE name = 'XP Legend';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'd4e5f6a7-b8c9-0123-defa-234567890123', id, CURRENT_TIMESTAMP - INTERVAL '8 days'
FROM badges WHERE name = 'First Step';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'e5f6a7b8-c9d0-1234-efab-345678901234', id, CURRENT_TIMESTAMP - INTERVAL '9 days'
FROM badges WHERE name = 'First Step';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'e5f6a7b8-c9d0-1234-efab-345678901234', id, CURRENT_TIMESTAMP - INTERVAL '6 days'
FROM badges WHERE name = 'Chat Explorer';

INSERT INTO user_badges (user_id, badge_id, earned_at)
SELECT 'e5f6a7b8-c9d0-1234-efab-345678901234', id, CURRENT_TIMESTAMP - INTERVAL '3 days'
FROM badges WHERE name = 'Consistency King';

-- ============================================================
-- SAMPLE NOTIFICATIONS
-- ============================================================

INSERT INTO notifications (user_id, title, message, type, is_read) VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', '🎯 Badge Earned!', 'Congratulations! You earned the "First Step" badge for completing your first assessment!', 'badge', TRUE),
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', '⭐ New Badge: High Achiever!', 'Amazing! You scored 90%+ in your Web Development assessment and earned the "High Achiever" badge!', 'badge', FALSE),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', '🎯 Assessment Completed', 'You scored 95% in Data Science & ML. Excellent performance! Check your detailed report.', 'assessment', TRUE),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', '💼 New Internship Match', 'ML Research Intern at Google India matches your profile! Apply before seats fill up.', 'internship', FALSE),
('e5f6a7b8-c9d0-1234-efab-345678901234', '🔥 7-Day Streak!', 'You''ve maintained a 7-day learning streak! You earned the "Consistency King" badge and 250 XP!', 'badge', FALSE),
('d4e5f6a7-b8c9-0123-defa-234567890123', '📊 Domain Assessment Available', 'New Finance & FinTech questions have been added. Test your updated knowledge!', 'assessment', FALSE);

-- ============================================================
-- SAMPLE CHAT SESSIONS
-- ============================================================

INSERT INTO chat_sessions (id, user_id, title) VALUES
('f1a2b3c4-d5e6-7890-abcd-ef1234567891', 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'Career path to becoming a Backend Engineer'),
('f2a3b4c5-d6e7-8901-bcde-f12345678902', 'b2c3d4e5-f6a7-8901-bcde-f12345678901', 'How to prepare for ML engineer interviews'),
('f3a4b5c6-d7e8-9012-cdef-123456789013', 'e5f6a7b8-c9d0-1234-efab-345678901234', 'AWS vs Azure for DevOps career');

INSERT INTO chat_messages (session_id, role, content) VALUES
('f1a2b3c4-d5e6-7890-abcd-ef1234567891', 'user', 'What skills do I need to become a backend engineer at a startup like Zepto or Swiggy?'),
('f1a2b3c4-d5e6-7890-abcd-ef1234567891', 'assistant', 'Great question! To land a backend role at high-growth startups like Zepto or Swiggy, focus on these key areas:

**Core Skills:**
1. **Programming** - Python or Go (both used heavily at these companies)
2. **Databases** - PostgreSQL, MySQL, Redis for caching
3. **Message Queues** - Kafka or RabbitMQ for async processing
4. **API Design** - REST APIs, gRPC for microservices

**System Design:**
- Learn to design distributed systems
- Understand CAP theorem, consistency vs availability tradeoffs
- Study how to handle millions of concurrent requests

**Indian Startup Stack (2024):**
- Zepto uses Go, Python, Kafka, PostgreSQL, Redis
- Swiggy uses Go, Java, Kafka, MongoDB, Redis

**Roadmap:**
1. Master Data Structures & Algorithms (6 months)
2. Build 3-4 backend projects with real APIs
3. Learn Docker & basic Kubernetes
4. Practice system design from "Designing Data-Intensive Applications" book

**Interview Prep:**
- LeetCode (150+ problems, focus on medium)
- System design practice on excalidraw
- Contribute to open-source Go/Python projects

Would you like a detailed week-by-week study plan?'),
('f1a2b3c4-d5e6-7890-abcd-ef1234567891', 'user', 'Yes please! A 3-month plan would be great.'),
('f2a3b4c5-d6e7-8901-bcde-f12345678901', 'user', 'I want to crack ML engineer interviews at Google or Microsoft India. Where do I start?'),
('f2a3b4c5-d6e7-8901-bcde-f12345678901', 'assistant', 'Excellent goal! ML engineer interviews at Google/Microsoft India are intense but very achievable. Here''s what they test:

**Interview Structure:**
1. **Coding rounds** (2-3): Data structures, algorithms — same as SWE
2. **ML System Design** (1-2): Design recommendation system, search ranking, fraud detection
3. **ML Theory** (1-2): Math, probability, ML concepts, debugging models
4. **Behavioral** (1): Leadership, collaboration, impact

**Key ML Topics to Master:**
- Linear/Logistic Regression, Decision Trees, Ensemble Methods
- Neural Networks, CNNs, RNNs, Transformers
- ML system design: feature engineering, training pipelines, serving infrastructure
- Statistics: Hypothesis testing, Bayesian inference, A/B testing
- SQL for feature engineering

**Recommended Resources:**
- "Designing ML Systems" by Chip Huyen (must-read)
- "Machine Learning Systems Design" (educative.io)
- fast.ai practical deep learning course
- LeetCode ML questions

**Timeline (6 months):**
- Month 1-2: DSA + ML fundamentals review
- Month 3-4: ML system design practice
- Month 5-6: Mock interviews + apply

You already have a 95% score in our ML assessment — you have a strong foundation! 🎉');

-- ============================================================
-- XP TRANSACTIONS for sample users
-- ============================================================

INSERT INTO xp_transactions (user_id, amount, reason, reference_type) VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 100, 'assessment_completed', 'assessment'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 50, 'badge_earned', 'badge'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 200, 'badge_earned', 'badge'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 100, 'assessment_completed', 'assessment'),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 200, 'assessment_completed', 'assessment'),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 150, 'badge_earned', 'badge'),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 200, 'badge_earned', 'badge'),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', 100, 'badge_earned', 'badge'),
('e5f6a7b8-c9d0-1234-efab-345678901234', 250, 'streak_maintained', 'streak'),
('e5f6a7b8-c9d0-1234-efab-345678901234', 75, 'badge_earned', 'badge'),
('e5f6a7b8-c9d0-1234-efab-345678901234', 400, 'badge_earned', 'badge');

-- ============================================================
-- END OF SEED DATA
-- ============================================================
