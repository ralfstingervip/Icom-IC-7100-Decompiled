; ============================================================================
; Function: sub_8064390
; Address:  0x08064390 - 0x080643B8 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0x08066ABA (sub_8066AB6) [Code_Near_Call]
; Callees (6):
;   -> 0x08001B6C (sub_8001B6C) [Code_Near_Call]
;   -> 0x08031148 (sub_8031148) [Code_Near_Call]
;   -> 0x08001AF4 (sub_8001AF4) [Code_Near_Call]
;   -> 0x080643B8 (sub_80643B8) [Code_Near_Call]
;   -> 0x08064C00 (sub_8064C00) [Code_Near_Call]
;   -> 0x08032960 (sub_8032960) [Code_Near_Call]
; ============================================================================

sub_8064390:
  ; XREF IN: 0x08066ABA(Code_Near_Call)
  08064390  80B5              PUSH    {R7,LR}
  08064392  9DF7EBFB          BL      sub_8001B6C  ; XREF OUT: 0x08001B6C:sub_8001B6C
  08064396  CCF7D7FE          BL      sub_8031148  ; XREF OUT: 0x08031148:sub_8031148
  0806439A  9DF7ABFB          BL      sub_8001AF4  ; XREF OUT: 0x08001AF4:sub_8001AF4
  0806439E  00F00BF8          BL      sub_80643B8  ; XREF OUT: 0x080643B8:sub_80643B8
  080643A2  00F02DFC          BL      sub_8064C00  ; XREF OUT: 0x08064C00:sub_8064C00
  080643A6  DFF86404          LDR.W   R0, =byte_20001E24  ; XREF OUT: 0x0806480C:off_806480C, 0x20001E24:byte_20001E24
  080643AA  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001E24:byte_20001E24
  080643AC  0128              CMP     R0, #1
  080643AE  02D1              BNE     locret_80643B6  ; XREF OUT: 0x080643B6:locret_80643B6
loc_80643B0:
  ; XREF IN: 0x080643B4(Code_Near_Jump)
  080643B0  CEF7D6FA          BL      sub_8032960  ; XREF OUT: 0x08032960:sub_8032960
  080643B4  FCE7              B       loc_80643B0  ; XREF OUT: 0x080643B0:loc_80643B0
locret_80643B6:
  ; XREF IN: 0x080643AE(Code_Near_Jump)
  080643B6  01BD              POP     {R0,PC}
