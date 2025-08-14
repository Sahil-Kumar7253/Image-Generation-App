const { GoogleGenerativeAI } = require("@google/generative-ai");
const axios = require('axios');
const FormData = require('form-data');
require("dotenv").config();

const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY)

const HF_API_URL = "https://api-inference.huggingface.co/models/stabilityai/stable-diffusion-xl-base-1.0";
const HF_API_KEY = process.env.HF_API_KEY;


console.log(process.env.GEMINI_API_KEY)

async function generateImage(req,res){
    const {prompt} = req.body;
    try{
       
        if(!prompt){
            return res.status(400).json({error : "Prompt is required"}) 
        }

        const model = genAI.getGenerativeModel({
            model : "gemini-2.0-flash",
            generationConfig: {
                responseMimeType: 'application/json',
            },
        });
        const instruction = `
            You are an expert prompt engineer for a text-to-image AI. Generate a JSON object with a single key "prompt". The value should be one single, descriptive paragraph for the following user idea. Do not include any other text or explanation. User idea: ${prompt}
        `;
        const result = await model.generateContent(instruction);
        const responseText = result.response.text();

        const jsonResponse = JSON.parse(responseText);
        const detailedPrompt = jsonResponse.prompt;

        console.log("Detailed Prompt From Gemini : " + detailedPrompt);
  
        console.log('🎨 Sending prompt to HUGGINGFACE API...');

        const response = await axios.post(
            HF_API_URL,
            {
                inputs: detailedPrompt,
            },
            {
                headers: {
                    Accept: 'image/png',
                    Authorization: `Bearer ${HF_API_KEY}`,
                    'Content-Type': 'application/json',
                },
                responseType: 'arraybuffer',
            }

        )

        if(response.status === 200){
            const imageBase64 = Buffer.from(response.data).toString('base64');
            
            res.status(200).json({
                message  : "Image generated successfully",
                imageBase64 : imageBase64});
        }else{
            throw new Error(`${response.status}: ${response.data.toString()}`);
        }

    }catch(error){
        console.error('Full error object:', error);
        const errorMessage = error.response ? JSON.stringify(error.response.data) : error.message;
        console.error('Error generating image:', errorMessage);
        res.status(500).json({ error: `Failed to generate image: ${errorMessage}` });
    }
}

module.exports = {generateImage};