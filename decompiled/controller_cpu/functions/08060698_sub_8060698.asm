; ============================================================================
; Function: sub_8060698
; Address:  0x08060698 - 0x080606DC (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0x080600E2 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060698:
  ; XREF IN: 0x080600E2(Code_Near_Call)
  08060698  70B5              PUSH    {R4-R6,LR}
  0806069A  0446              MOV     R4, R0
  0806069C  0D46              MOV     R5, R1
  0806069E  1E46              MOV     R6, R3
  080606A0  1A20              MOVS    R0, #0x1A
  080606A2  3070              STRB    R0, [R6]
  080606A4  0323              MOVS    R3, #3
  080606A6  0FF6B402          ADR.W   R2, unk_8060F5C  ; XREF OUT: 0x08060F5C:unk_8060F5C
  080606AA  2046              MOV     R0, R4
  080606AC  00F042FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080606B0  FF28              CMP     R0, #0xFF
  080606B2  0FD1              BNE     loc_80606D4  ; XREF OUT: 0x080606D4:loc_80606D4
  080606B4  DFF8F804          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  080606B8  90F84B00          LDRB.W  R0, [R0,#(byte_2000108F - 0x20001044)]  ; XREF OUT: 0x2000108F:byte_2000108F
  080606BC  0028              CMP     R0, #0
  080606BE  07BF              ITTEE EQ
  080606C0  0623              MOVEQ   R3, #6
  080606C2  0FF6A802          ADREQ.W R2, unk_8060F6C  ; XREF OUT: 0x08060F6C:unk_8060F6C
  080606C6  0623              MOVNE   R3, #6
  080606C8  0FF6C002          ADRNE.W R2, unk_8060F8C  ; XREF OUT: 0x08060F8C:unk_8060F8C
  080606CC  2946              MOV     R1, R5
  080606CE  2046              MOV     R0, R4
  080606D0  00F030FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
loc_80606D4:
  ; XREF IN: 0x080606B2(Code_Near_Jump)
  080606D4  FF28              CMP     R0, #0xFF
  080606D6  18BF              IT NE
  080606D8  7070              STRBNE  R0, [R6,#1]
  080606DA  70BD              POP     {R4-R6,PC}
