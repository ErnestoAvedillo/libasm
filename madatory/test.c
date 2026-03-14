#include <stdio.h>
#include <string.h>
extern int ft_strlen(const char *str);
extern char *ft_strcpy(char *dest, const char *src);
extern int ft_strcmp(const char *s1, const char *s2);

void test_ft_strlen(char *str)
{
    int length1 = ft_strlen(str);
    int length2 = strlen(str);
    printf("My funct Length of '%s' is %d\n", str, length1);
    printf("Original Length of '%s' is %d\n", str, length2);
    printf("-----------------------\n");
}

void test_ft_strcpy(char *src)
{
    char dest1[100];
    char dest2[100];
    ft_strcpy(dest1, src);
    strcpy(dest2, src);
    printf("My funct Copied string is: %s\n", dest1);
    printf("Original Copied string is: %s\n", dest2);
    printf("-----------------------\n");
}

void test_ft_strcmp(char *s1, char *s2)
{
    int result1 = ft_strcmp(s1, s2);
    int result2 = strcmp(s1, s2);
    printf("My funct Comparing '%s' and '%s': %d\n", s1, s2, result1);
    printf("Original Comparing '%s' and '%s': %d\n", s1, s2, result2);
    printf("-----------------------\n");
}

int main()
{
    printf("Testing ft_strlen...\n");
    char *str = "Hello, world!";
    test_ft_strlen(str);
    test_ft_strlen("");
    char *long_str = "This is a longer string to test the ft_strlen function.";
    test_ft_strlen(long_str);

    printf("Testing ft_strcpy...\n");
    test_ft_strcpy(str);
    test_ft_strcpy("");
    test_ft_strcpy(long_str);

    printf("Testing ft_strcmp...\n");
    char *s1 = "Hello";
    char *s2 = "Hello";
    char *s3 = "World";
    char *s4 = "Word";
    test_ft_strcmp(s1, s2);
    test_ft_strcmp(s1, s3);
    test_ft_strcmp(s3, s4);
    test_ft_strcmp(s4, s3);
    return 0;
}