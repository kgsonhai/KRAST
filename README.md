# KARST: Knowledge-Augmented Human Action Recognition via Prompt Tuning with Structured Text

This repository provides the supplementary resources for the paper:

- The submission video
- A description of the ChatGPT-based prompt generation process
- The exact prompt templates
- The complete textual prompts for all action classes
- Per-class classification performance
- The confusion matrix

---

## Submission Video

[![Watch the KARST submission video](./assets/thumbnail-video.png)](https://drive.google.com/file/d/1z1h0eE81KqhpeaVsiECyftD-TPcRv2gC/view?usp=sharing)

Click the image above or use the link below to watch the full submission video.

**[Watch the full submission video on Google Drive](https://drive.google.com/file/d/1z1h0eE81KqhpeaVsiECyftD-TPcRv2gC/view?usp=sharing)**

---

## Prompt Generation Using ChatGPT

We used **GPT-4.1** to generate the initial class-level textual descriptions for the ETRI-Activity3D action classes.

For each action class, three complementary types of textual knowledge were constructed:

1. **Hierarchical description (H)**  
   Describes the relationship between the action class and its predefined Level-1 and Level-2 semantic categories.

2. **Semantic description (S)**  
   Describes visually observable information, including body parts, motion patterns, manipulated objects, posture, spatial context, and interaction with the surrounding environment.

3. **Discriminative description (D)**  
   Highlights visual cues that distinguish the target action from semantically or visually similar actions.

The prompt construction process consisted of two stages:

1. GPT-4.1 generated the initial descriptions using the predefined prompt templates below.
2. Each generated description was manually reviewed and refined for clarity, consistency, and visual grounding.

During manual curation, ambiguous wording, subjective interpretations, hidden intentions, and information that could not be observed from RGB video were removed.

All descriptions were finalized before the final test-set evaluation. Test-set labels, predictions, error patterns, and confusion matrices were not used to generate, select, or refine the prompts.

Similar action groups were identified using:

- Action class names
- Predefined hierarchical categories
- Semantic similarity between action meanings
- Observable visual similarities
- Class-level text-embedding similarity

---

## Exact ChatGPT Prompt Templates

### Hierarchical Prompt

> Given the action class “[ACTION_NAME]”, the Level-1 category “[LEVEL_1_CATEGORY]”, and the Level-2 category “[LEVEL_2_CATEGORY]”, generate one concise sentence describing the action in a hierarchical way. The sentence should explicitly mention that the action belongs to the Level-2 category, which is part of the Level-1 category. Use the format: “A person is [performing/doing] a [Level-2 category], which is part of [Level-1 category].”

### Semantic Prompt

> Given the action class “[ACTION_NAME]”, generate a concise visual description of the action for video-based action recognition. The description should focus only on visually observable cues, including body parts, motion patterns, manipulated objects, spatial context, and typical interaction with the environment. Avoid subjective interpretation, hidden intention, or information that cannot be observed from RGB video.

### Discriminative Prompt

> Given the target action “[ACTION_NAME]” and the visually or semantically similar actions “[SIMILAR_ACTIONS]”, generate a short discriminative description that highlights the key visual cues distinguishing the target action from the similar actions. Focus on differences in manipulated objects, body motion, hand configuration, direction of movement, and interaction context. Avoid using test-set prediction results or dataset-specific errors.

---

## Full Class-Specific Text Prompts

The complete textual prompts for all 55 ETRI-Activity3D action classes are available on the following interactive webpage:

### [View the Full ETRI-Activity3D Prompts](https://etri3ddescription.vercel.app/)

For each action class, the webpage provides the class ID, action name, and the complete textual description combining:

- **Hierarchical description** shown in red
- **Semantic description** shown in green
- **Discriminative description** shown in blue

---

## Per-Class Classification Performance

Per-class classification accuracy is computed from the confusion matrix as:

```text
Accuracy_i = C[i, i] / sum_j C[i, j]
```

where `C[i, i]` is the number of correctly classified samples belonging to class `i`, and the denominator is the total number of test samples for that class.


### Per-Class F1-Score and Sequence Distribution

![Per-class F1-score and sequence distribution](assets/F1-score_per-class_performance.png)

**Figure 1. Per-class F1-score and test-sequence distribution on the ETRI-Activity3D dataset.**  
The blue line shows the F1-score of each action class using the left vertical axis, while the pink bars show the number of evaluated video sequences using the right vertical axis. The horizontal axis represents the 55 action classes. This visualization allows class-level recognition performance to be examined together with the class-frequency distribution.

### Confusion Matrix

![Confusion matrix](assets/confusion_matrix_ETRI.png)

**Figure 2. Confusion matrix of KARST on the ETRI-Activity3D test set.**  
Rows correspond to the true action labels, while columns correspond to the predicted labels. Diagonal cells represent correctly classified samples, whereas off-diagonal cells represent misclassifications between action classes. The strong diagonal pattern indicates that most test samples were assigned to their correct action classes. The color intensity represents the number of samples in each cell.

## Acknowledgements
Our code is based on [Vita-CLIP](https://github.com/TalalWasim/Vita-CLIP)
