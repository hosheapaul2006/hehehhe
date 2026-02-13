import dotenv from 'dotenv';
import axios from 'axios';

dotenv.config({ path: '.env.local' });

const GROQ_API_KEY = process.env.GROQ_API_KEY;
const GROQ_MODEL = 'llama3-70b-8192';

console.log('Testing Groq API...');
console.log('API Key:', GROQ_API_KEY ? `${GROQ_API_KEY.substring(0, 10)}...` : 'NOT FOUND');
console.log('Model:', GROQ_MODEL);

async function testGroq() {
    try {
        const response = await axios.post(
            'https://api.groq.com/openai/v1/chat/completions',
            {
                model: GROQ_MODEL,
                messages: [
                    {
                        role: "user",
                        content: "Say 'Hello from Groq!' in one sentence."
                    }
                ],
                max_tokens: 50
            },
            {
                headers: {
                    'Authorization': `Bearer ${GROQ_API_KEY}`,
                    'Content-Type': 'application/json'
                }
            }
        );

        console.log('\n✅ SUCCESS!');
        console.log('Response:', response.data.choices[0].message.content);
    } catch (error) {
        console.log('\n❌ ERROR!');
        console.log('Status:', error.response?.status);
        console.log('Message:', error.response?.data?.error?.message || error.message);
    }
}

testGroq();
