package com.example.SpringMVCNoSQL.exceptions;

import com.example.SpringMVCNoSQL.dto.response.ErrorResponseDto;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.time.LocalDateTime;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(value = Exception.class)
    @ResponseStatus
    public ErrorResponseDto handleException(Exception e) {

        ErrorResponseDto errResponse = ErrorResponseDto.builder()
                .error(Exception.class.getName())
                .expMessage(e.getMessage())
                .statusCode(HttpStatus.INTERNAL_SERVER_ERROR.value())
                .timeStamp(LocalDateTime.now())
                .build();
        return errResponse;
    }

    @ExceptionHandler(value = NullPointerException.class)
    @ResponseStatus(value = HttpStatus.BAD_REQUEST)
    public ErrorResponseDto handleNullPointerException(NullPointerException exp) {
        ErrorResponseDto errResponse = ErrorResponseDto.builder()
                .error(NullPointerException.class.getName())
                .expMessage(exp.getMessage())
                .statusCode(HttpStatus.BAD_REQUEST.value())
                .timeStamp(LocalDateTime.now())
                .build();
        return errResponse;
    }
}
