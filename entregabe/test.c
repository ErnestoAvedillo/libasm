#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <stdlib.h>
extern int ft_strlen(const char *str);
extern char *ft_strcpy(char *dest, const char *src);
extern int ft_strcmp(const char *s1, const char *s2);
extern int ft_write(int fd, const void *buf, size_t count);
extern ssize_t ft_read(int fd, void *buf, size_t count);
extern char *ft_strdup(const char *s);
extern char *ft_strpbrk(const char *s, const char *accept);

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

void test_ft_write(char *str)
{
    int result1 = ft_write(1, str, ft_strlen(str));
    int result2 = write(1, str, ft_strlen(str));
    printf("My funct Writing '%s': %d\n", str, result1);
    printf("Original Writing '%s': %d\n", str, result2);
    printf("-----------------------\n");
}

void test_ft_read(int fd)
{
    char buffer1[100];
    char buffer2[100];
    ssize_t result1 = ft_read(fd, buffer1, sizeof(buffer1) - 1);
    ft_write(1, "\n", 1); // Print a newline for better readability
    ssize_t result2 = read(fd, buffer2, sizeof(buffer2) - 1);
    ft_write(1, "\n", 1); // Print a newline for better readability
    if (result1 >= 0)
        buffer1[result1] = '\0';
    if (result2 >= 0)
        buffer2[result2] = '\0';
    printf("My funct Read input: '%s' (bytes read: %zd)\n", buffer1, result1);
    printf("Original Read input: '%s' (bytes read: %zd)\n", buffer2, result2);
    printf("-----------------------\n");
}

int main()
{
    printf("Testing ft_strlen...\n");
    char *str = "Hello, world!";
    test_ft_strlen(str);
    test_ft_strlen("");
    char *long_str = "This is a longer string to test the ft_strlen function.\n";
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

    printf("Testing ft_write...\n");
    test_ft_write(str);
    test_ft_write("");
    test_ft_write(long_str);

    printf("Testing ft_read... (Please enter some input and press Enter)\n");
    int fd = open("./texto.txt", O_RDONLY);
    test_ft_read(fd);
    close(fd);

    printf("Testing ft_strdup...\n");
    char *dup2 = strdup(long_str);
    printf("Original Duplicated string is: %s\n", dup2);
    char *dup1 = ft_strdup(long_str);
    printf("My funct Duplicated string is: %s\n", dup1);
    printf("-----------------------\n");
    free(dup1);
    free(dup2);

    printf("Testing ft_strpbrk...\n");
    char *target = "Hello, world!";
    char *control = "aeiou";
    char *result1 = ft_strpbrk(target, control);
    char *result2 = strpbrk(target, control);
    printf("My funct: First occurrence in '%s' of any char in '%s': %s\n", target, control, result1);
    printf("Original: First occurrence in '%s' of any char in '%s': %s\n", target, control, result2);
    printf("-----------------------\n");

    return 0;
}