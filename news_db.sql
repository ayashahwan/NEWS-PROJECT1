
CREATE DATABASE IF NOT EXISTS newsphere_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE newsphere_db;


CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE IF NOT EXISTS articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    image_url VARCHAR(255),
    category_id INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);


CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- إدخال التصنيفات
INSERT IGNORE INTO categories (name) VALUES 
('Breaking News'),
('Latest News'),
('Trending'),
('Sports'),
('Politics'),
('Technology');

-- إدخال المقالات
INSERT INTO articles (title, content, image_url, category_id) VALUES
('Belgium: Fire Severely Damages Tomorrowland Main Stage',
'Belgium: A fire has "severely damaged" the main stage of the Tomorrowland music festival just two days before it was set to begin.',
'imgs/trending1.jpg', (SELECT id FROM categories WHERE name = 'Trending')),

('UK Scandal Over Afghan Information Leak',
'UK: There''s an ongoing scandal regarding the UK leaking information about thousands of Afghans, leading to pleas from "betrayed" interpreters whose families are now "waiting for death."',
'imgs/trending2.jpg', (SELECT id FROM categories WHERE name = 'Trending')),

('Astronomers Capture Birth of New Solar System',
'Space: Astronomers have captured the birth of a new solar system around a sun-like baby star.',
'imgs/ENT3.jpg', (SELECT id FROM categories WHERE name = 'Trending')),

('Woman Arrested for Seducing and Blackmailing Buddhist Monks',
'Crime: A woman has been arrested for allegedly seducing and blackmailing Buddhist monks for millions.',
'imgs/ENT1.jpg', (SELECT id FROM categories WHERE name = 'Trending')),

('Paris Saint-Germain coach Luis Enrique urges team to win Club World Cup',
'East Rutherford (United States) (AFP) – Paris Saint-Germain coach Luis Enrique on Friday urged his team to round off the best season in the club''s history by winning the Club World Cup, but warned not to expect Sunday''s final against Chelsea to be a "simple formality". "This is absolutely not going to be a simple formality," the Spanish coach insisted, refusing to accept that PSG are necessarily overwhelming favourites to lift the trophy at MetLife Stadium despite their fearsome form.',
'imgs/sports2.jpg', (SELECT id FROM categories WHERE name = 'Sports')),

('Liverpool to retire number 20 shirt in honour of forward Diogo Jota',
'Liverpool are to retire the number 20 shirt in honour of forward Diogo Jota, who tragically died in a car crash along with his brother Andre Silva. The Reds took the decision after consulting with Jota''s wife Rute Cardoso and his family which means the Portugal international "will forever be Liverpool''s number 20". A Liverpool statement, external said the number "will be retired in honour and memory of Diogo across all levels", including the women''s team and throughout the academy.',
'imgs/sports1.jpg', (SELECT id FROM categories WHERE name = 'Sports')),

('On the 644th day of the genocide in Gaza',
'On the 644th day of the genocide in Gaza, Western media outlets report an increasing likelihood of progress in the Doha negotiations regarding a ceasefire agreement, the exchange of prisoners, and the end of the war in Gaza, while Israeli soldiers continue to fall on the battlefield.',
'imgs/politics1.jpg', (SELECT id FROM categories WHERE name = 'Politics')),

('Trump hopes no more U.S. bombing of Iran',
'WASHINGTON—Sitting across from Israeli Prime Minister Benjamin Netanyahu on Monday at the White House, President Trump said he hoped there would be no more U.S. bombing of Iran. “I can’t imagine wanting to do that,” Trump said.',
'imgs/politics2.avif', (SELECT id FROM categories WHERE name = 'Politics')),

('Psychological issues among Israeli soldiers rise',
'The Italian website InsideOver has published a report highlighting the deep psychological issues faced by Israeli soldiers after participating in the wars against Gaza and Lebanon. It describes the increase in suicides among them as evidence of a profound catastrophe, worsened by the negligence of official institutions toward these alarming figures.',
'imgs/politics3.jpg', (SELECT id FROM categories WHERE name = 'Politics')),

('Google Gemini Launches Dynamic Video Feature',
'Google Gemini, the default digital assistant on modern Android devices, is getting a new feature that can turn your still photos into videos. Powered by its most powerful video generation model – Veo 3, the tech giant says users can now transform their favourite “photos into dynamic eight-second video clips with sound.”',
'imgs/tec2.jpg', (SELECT id FROM categories WHERE name = 'Technology')),

('2025 Esports World Cup Opens in Riyadh',
'Riyadh, July 11, 2025, SPA -- The 2025 Esports World Cup launched yesterday in Riyadh, with a global opening ceremony held in Boulevard Riyadh City, amid a large public attendance and millions of viewers around the world through live broadcasts.',
'imgs/tec3.jpg', (SELECT id FROM categories WHERE name = 'Technology')),

('AI Transforming Virtual Reality Experiences',
'Artificial Intelligence (AI) has become a transformative force in the field of Virtual Reality (VR), revolutionizing how immersive experiences are created, managed, and interacted with. The integration of AI in VR enhances user experience, aids in content creation, powers virtual avatars, and drives advancements in simulations and gaming.',
'imgs/tech.jpg', (SELECT id FROM categories WHERE name = 'Technology')),

('Generative AI and 5G: Unlocking New Opportunities',
'Over the past few weeks, I’ve written about the impact of generative AI on 5G networks. The potential scale of these impacts could be staggering, ranging from network planning, spectrum management, enhanced user experiences via content optimization, virtualization, network slicing, as well as predictive maintenance and security. Truly, there does not seem like any area of the wireless cellular network that might not be impacted by these tremendous technologies. In the final blog post, I’m pulling the focus back out of the weeds and bringing it up to a big picture level by looking at how the convergence of artificial intelligence (AI) and 5G technology can potentially unlock new opportunities across various sectors.',
'imgs/tech4.jpg', (SELECT id FROM categories WHERE name = 'Technology')),

('Major Earthquake Strikes East Asian Coast, Tsunami Warning Issued',
'A powerful earthquake with a preliminary magnitude of 7.9 has struck off the eastern coast of Asia, triggering widespread panic and prompting tsunami warnings across the region. The quake occurred at approximately 4:12 PM local time, with its epicenter located near the Pacific Ocean. Authorities in Japan, Taiwan, and the Philippines have issued urgent evacuation alerts for coastal communities. No immediate reports of casualties or damage have been confirmed, but residents are urged to stay alert and follow official guidance.',
'imgs/breaking1.jpg', (SELECT id FROM categories WHERE name = 'Breaking News')),

('Global Stock Markets Plunge Amid Escalating Geopolitical Tensions',
'Global stock markets suffered significant losses today as escalating geopolitical tensions rattled investor confidence. Major indices across Europe, Asia, and North America saw sharp declines, with the Dow Jones Industrial Average dropping over 600 points in early trading. Analysts cite rising uncertainty in Eastern Europe and the South China Sea as key drivers of market volatility. Investors are being advised to exercise caution amid heightened risk and rapidly evolving international developments.',
'imgs/breaking2.jpg', (SELECT id FROM categories WHERE name = 'Breaking News')),

('Breaking: Scientists Announce Breakthrough in Alzheimer''s Treatment',
'In a major scientific breakthrough, researchers have announced the development of a new experimental drug that significantly slows the progression of Alzheimer’s disease. The treatment, tested in a large international clinical trial, showed a 45% improvement in memory retention and cognitive function among early-stage patients. Scientists are calling it a "milestone" in the fight against neurodegenerative disorders. Regulatory approval processes are now underway, offering renewed hope to millions of families worldwide.',
'imgs/breaking3.jpg', (SELECT id FROM categories WHERE name = 'Breaking News')),

('7:15 PM EEST - Major Power Outage Hits Northern Gaza Strip',
'A widespread power outage has struck the northern Gaza Strip, leaving tens of thousands of residents without electricity. The blackout began at approximately 7:15 PM local time and is believed to be caused by damage to key infrastructure. Local authorities and utility companies are working to assess the situation and restore power. Hospitals and emergency services have switched to backup generators. Residents are urged to stay calm and limit electricity use once power is restored to avoid further strain on the grid.',
'imgs/latest1.jpg', (SELECT id FROM categories WHERE name = 'Latest News')),

('6:40 PM EEST - International Aid Convoy Enters Rafah Crossing',
'An international aid convoy has successfully entered the Gaza Strip through the Rafah Crossing at 6:40 PM local time, bringing much-needed humanitarian supplies to the region. The convoy, coordinated by multiple international relief agencies, includes food, medical equipment, and emergency shelter materials. This marks the first major delivery of aid in over two weeks amid ongoing security challenges. Local officials have welcomed the assistance, stressing the urgent need for continued humanitarian support.',
'imgs/latest2.jpg', (SELECT id FROM categories WHERE name = 'Latest News')),

('4:25 PM Massive Fire Erupts in Downtown Amman, Jordan',
'A massive fire broke out at 4:25 PM in a commercial complex in downtown Amman, Jordan, sending thick plumes of smoke across the city skyline. Firefighters rushed to the scene and are working to contain the flames, which have already damaged several nearby shops and buildings. Authorities have begun evacuating the area, and initial reports indicate no casualties. The cause of the fire remains under investigation, and residents are urged to avoid the vicinity.',
'imgs/latest3.png', (SELECT id FROM categories WHERE name = 'Latest News'));
