df = readtable('ClimateData.csv', 'ReadVariableNames', false);
df.Properties.VariableNames = {'Temperature_C','WindSpeed_mph','WindDirection_deg','Precipitation_mm','Humidity_pct'};

disp('===== First 5 rows =====');
disp(df(1:5,:));
disp(' ');

disp('===== Data shape (rows, columns) =====');
disp([height(df), width(df)]);
disp(' ');

disp('===== Data information =====');
summary(df);
disp(' ');

disp('===== Statistics =====');
data = table2array(df);
disp(round(mean(data),3));
disp(round(std(data),3));
disp(round(min(data),3));
disp(round(max(data),3));
disp(' ');

disp('===== Missing values per feature =====');
missing_counts = sum(ismissing(df));
disp(missing_counts);
disp(' ');

disp('===== Total missing values =====');
total_missing = sum(missing_counts);
disp(total_missing);
disp(' ');

df_normalized = (data - min(data)) ./ (max(data) - min(data));
disp('===== First 5 rows after normalization =====');
disp(df_normalized(1:5,:));
disp(' ');
disp('===== Normalized statistics =====');
disp(round(mean(df_normalized),3));
disp(round(std(df_normalized),3));
disp(round(min(df_normalized),3));
disp(round(max(df_normalized),3));
disp(' ');

df_standardized = (data - mean(data)) ./ std(data);
disp('===== First 5 rows after standardization =====');
disp(round(df_standardized(1:5,:),3));
disp(' ');
disp('===== Standardized statistics =====');
disp(round(mean(df_standardized),3));
disp(round(std(df_standardized),3));
disp(round(min(df_standardized),3));
disp(round(max(df_standardized),3));
disp(' ');

outliers_3sigma = zeros(size(data));
for i = 1:size(data,2)
    col = data(:,i);
    mu = mean(col);
    s = std(col);
    outliers_3sigma(:,i) = abs(col-mu) > 3*s;
end
disp('===== Outlier count (3σ method) =====');
disp(sum(outliers_3sigma));

data_std = (data - mean(data)) ./ std(data);
cov_matrix = cov(data_std);
[eigenvectors, eigenvalues] = eig(cov_matrix);
eigenvalues = flip(diag(eigenvalues));
eigenvectors = flip(eigenvectors,2);
pca_result = data_std * eigenvectors(:,1:2);
explained_variance = eigenvalues/sum(eigenvalues);
cumulative_variance = sum(explained_variance(1:2));

disp('===== PCA explained variance =====');
fprintf('PC1: %.2f%%\n', explained_variance(1)*100);
fprintf('PC2: %.2f%%\n', explained_variance(2)*100);
fprintf('Cumulative: %.2f%%\n', cumulative_variance*100);
disp('===== First 5 rows after PCA =====');
disp(round(pca_result(1:5,:),3));

figure;
scatter(pca_result(:,1), pca_result(:,2), 30, 'filled');
xlabel('PC1');
ylabel('PC2');
title('PCA Result - 2D Projection');
grid on;