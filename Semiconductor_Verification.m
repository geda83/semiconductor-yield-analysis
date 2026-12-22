
clc;
clear;
close all;

%% 1. Load Python results

load('Semiconductor_Results.mat');

%% 2. Calculate manufacturing yield

total = numel(actual_labels);
passed = sum(actual_labels(:) == -1);
failed = sum(actual_labels(:) == 1);

yield_percent = (passed / total) * 100;
failure_percent = (failed / total) * 100;

%% 3. Display manufacturing results

fprintf('SEMICONDUCTOR YIELD ANALYSIS\n');
fprintf('============================\n');

fprintf('Total samples: %d\n', total);
fprintf('Passed: %d\n', passed);
fprintf('Failed: %d\n', failed);
fprintf('Yield: %.2f%%\n', yield_percent);
fprintf('Failure rate: %.2f%%\n', failure_percent);

%% 4. Plot manufacturing yield

figure;

pie([passed, failed], {
    sprintf('Passed: %.2f%%', yield_percent),
    sprintf('Failed: %.2f%%', failure_percent)
});

colormap([0 0.6 0; 1 0 0]);

title('Semiconductor Manufacturing Yield - MATLAB');

%% 5. Verify machine learning results

actual = test_labels(:);
original = original_predictions(:);
improved = improved_predictions(:);

total_test = numel(actual);
actual_failures = sum(actual == 1);

original_detected = sum((actual == 1) & (original == 1));
improved_detected = sum((actual == 1) & (improved == 1));

original_accuracy = mean(original == actual) * 100;
improved_accuracy = mean(improved == actual) * 100;

original_recall = original_detected / actual_failures * 100;
improved_recall = improved_detected / actual_failures * 100;

%% 6. Display model comparison

fprintf('\nMACHINE LEARNING RESULTS\n');
fprintf('=========================\n');

fprintf('Testing samples: %d\n', total_test);
fprintf('Actual failures: %d\n', actual_failures);

fprintf('\nORIGINAL MODEL\n');
fprintf('Detected failures: %d\n', original_detected);
fprintf('Accuracy: %.2f%%\n', original_accuracy);
fprintf('Recall: %.2f%%\n', original_recall);

fprintf('\nOPTIMIZED MODEL\n');
fprintf('Detected failures: %d\n', improved_detected);
fprintf('Accuracy: %.2f%%\n', improved_accuracy);
fprintf('Recall: %.2f%%\n', improved_recall);

%% 7. Plot model comparison

figure;

bar([original_recall, improved_recall], ...
    'FaceColor', [0 0.5 0.8]);

xticklabels({'Original Model', 'Optimized Model'});

ylabel('Failure Detection Rate (%)');
title('Semiconductor Failure Detection Comparison');

ylim([0 100]);
grid on;

%% 8. Display improvement

improvement = improved_recall - original_recall;

fprintf('\nRecall improvement: %.2f percentage points\n', ...
    improvement);
