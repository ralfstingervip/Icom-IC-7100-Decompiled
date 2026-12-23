; ============================================================================
; Function: sub_8001AF4
; Address:  0x08001AF4 - 0x08001B60 (size=108 bytes, chunks=1)
; Callers (2):
;   <- 0x0800162E (sub_80015B8) [Code_Near_Call]
;   <- 0x0806439A (sub_8064390) [Code_Near_Call]
; Callees (9):
;   -> 0x08001CEE (sub_8001CEE) [Code_Near_Call]
;   -> 0x08001E90 (sub_8001E90) [Code_Near_Call]
;   -> 0x080022AE (sub_80022AE) [Code_Near_Call]
;   -> 0x0800203C (sub_800203C) [Code_Near_Call]
;   -> 0x080020CA (sub_80020CA) [Code_Near_Call]
;   -> 0x08002300 (sub_8002300) [Code_Near_Call]
;   -> 0x0800213C (sub_800213C) [Code_Near_Call]
;   -> 0x0800230E (sub_800230E) [Code_Near_Call]
;   -> 0x080022C0 (sub_80022C0) [Code_Near_Call]
; ============================================================================

sub_8001AF4:
  ; XREF IN: 0x0800162E(Code_Near_Call), 0x0806439A(Code_Near_Call)
  08001AF4  10B5              PUSH    {R4,LR}
  08001AF6  88B0              SUB     SP, SP, #0x20
  08001AF8  72B6              CPSID   I
  08001AFA  0121              MOVS    R1, #1
  08001AFC  0420              MOVS    R0, #4
  08001AFE  00F0F6F8          BL      sub_8001CEE  ; XREF OUT: 0x08001CEE:sub_8001CEE
  08001B02  194C              LDR     R4, =TIM4_CR1  ; XREF OUT: 0x08001B68:off_8001B68, 0x40000800:TIM4_CR1
  08001B04  2046              MOV     R0, R4
  08001B06  00F0C3F9          BL      sub_8001E90  ; XREF OUT: 0x08001E90:sub_8001E90
  08001B0A  04A8              ADD     R0, SP, #0x28+var_18
  08001B0C  00F0CFFB          BL      sub_80022AE  ; XREF OUT: 0x080022AE:sub_80022AE
  08001B10  40F2FF10          MOVW    R0, #0x1FF
  08001B14  ADF81400          STRH.W  R0, [SP,#0x28+var_14]
  08001B18  04A9              ADD     R1, SP, #0x28+var_18
  08001B1A  2046              MOV     R0, R4
  08001B1C  00F08EFA          BL      sub_800203C  ; XREF OUT: 0x0800203C:sub_800203C
  08001B20  6020              MOVS    R0, #0x60 ; '`'
  08001B22  ADF80000          STRH.W  R0, [SP,#0x28+var_28]
  08001B26  0120              MOVS    R0, #1
  08001B28  ADF80200          STRH.W  R0, [SP,#0x28+var_26]
  08001B2C  0020              MOVS    R0, #0
  08001B2E  ADF80600          STRH.W  R0, [SP,#0x28+var_22]
  08001B32  00A9              ADD     R1, SP, #0x28+var_28
  08001B34  2046              MOV     R0, R4
  08001B36  00F0C8FA          BL      sub_80020CA  ; XREF OUT: 0x080020CA:sub_80020CA
  08001B3A  0821              MOVS    R1, #8
  08001B3C  2046              MOV     R0, R4
  08001B3E  00F0DFFB          BL      sub_8002300  ; XREF OUT: 0x08002300:sub_8002300
  08001B42  00A9              ADD     R1, SP, #0x28+var_28
  08001B44  2046              MOV     R0, R4
  08001B46  00F0F9FA          BL      sub_800213C  ; XREF OUT: 0x0800213C:sub_800213C
  08001B4A  0821              MOVS    R1, #8
  08001B4C  2046              MOV     R0, R4
  08001B4E  00F0DEFB          BL      sub_800230E  ; XREF OUT: 0x0800230E:sub_800230E
  08001B52  0121              MOVS    R1, #1
  08001B54  2046              MOV     R0, R4
  08001B56  00F0B3FB          BL      sub_80022C0  ; XREF OUT: 0x080022C0:sub_80022C0
  08001B5A  62B6              CPSIE   I
  08001B5C  08B0              ADD     SP, SP, #0x20 ; ' '
  08001B5E  10BD              POP     {R4,PC}
