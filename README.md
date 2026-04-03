# The Texture of a Threat
### Adversarial Training, CNNs, & Obfuscated Malware Detection

Accurately detecting malicious programs is an expanding field of research for machine learning (ML), with a novel approach incorporating a bytecode-to-image pipeline that produces images representative of software. These images are provided to convolutional neural networks (CNNs) to be examined for malicious pattern indicators. However, CNNs struggle to generalize these patterns effectively while still being robust against adversarial data, an issue which this research addresses with adversarial training. In this paper, three unique CNN architectures (a DBFS-MC-inspired baseline, MIRACLE, and PSP-CNN) are trained for binary classification with 15,000 benign and malicious software samples encoded into images for Android, Windows, and Linux operating systems. After benchmarking their performance on these original samples, these CNNs are tested against 15,000 obfuscated versions of the same software to quantify their robustness. Next, these architectures are retrained with these obfuscated samples and retested with both the original test data and obfuscated test data. The DBFS-MC-inspired CNN performs best of the three, with initial F1 scores of 98.9 for plain malware and 61.1 for obfuscated malware, the plain F1 dropping to 77.4 and the obfuscated F1 rising to 95.0 after the retraining step. MIRACLE and PSP-CNN performed well only on the original data initially and then the obfuscated data after retraining but were incomparable to DBFS-MC in terms of robustness. Although this research highlights the effectiveness of adversarial training for CNN robustness, the dramatic decrease in the ability of all the CNNs to simultaneously detect both ordinary and obfuscated malware strongly indicates that better methods are needed for cross-OS malware detection. 

This is a senior honors thesis for the Liberty University Honors college. The thesis can be read [here](./thesis.docxs). The neural nets that I attempted to reproduce are:

 - Alam, I., Samiullah, Md., Asaduzzaman, S., Kabir, U., Aahad, A., & Woo, S. (2024). MIRACLE: Malware image recognition and classification by layered extraction. Data Mining and Knowledge Discovery, 39(1). https://doi.org/10.1007/s10618-024-01078-z   
 - Asam, M., Hussain, S. J., Mohatram, M., Khan, S. H., Jamal, T., Zafar, A., Khan, A., Ali, M. U., & Zahoora, U. (2021). Detection of exceptional malware variants using deep boosted feature spaces and machine learning. Applied Sciences, 11(21). https://doi.org/10.3390/app112110464 
 - Jiang, J., & Zhang, Y. (2023). A pyramid stripe pooling-based convolutional neural network for malware detection and classification. Journal of Ambient Intelligence and Humanized Computing, 14(3), 2785–2796. https://doi.org/10.1007/s12652-023-04522-y 

### Malware Viz
I produced visualizations with the MalVis-B obfuscator (incorporating 32-byte sliding window Shannon entropy and 2-byte n-grams) from the [Malvis repository](https://github.com/makkawysaleh/MalVis).

### Elf Virus, plain and packed

![Plain](./pics/elf_virus_plain.png)
![Packed](./pics/elf_virus_packed.png)

### APK Virus, plain and packed

![Plain](./pics/apk_virus_plain.png)
![Packed](./pics/apk_virus_packed.png)

### PE Photocopy binary, benign

![Benign](./pics/pe_photocopy.png)

### ELF Whoami binary, plain

![Benign](./pics/elf_x86_64_whoami_plain.png)

