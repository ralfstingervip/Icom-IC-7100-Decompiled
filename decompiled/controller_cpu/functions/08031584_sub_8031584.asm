; ============================================================================
; Function: sub_8031584
; Address:  0x08031584 - 0x080315DE (size=90 bytes, chunks=1)
; Callers (7):
;   <- 0x08030E9C (sub_8030E6A) [Code_Near_Call]
;   <- 0x08030F3C (sub_8030E6A) [Code_Near_Call]
;   <- 0x0803104A (sub_8030E6A) [Code_Near_Call]
;   <- 0x08031E56 (sub_8031DD8) [Code_Near_Call]
;   <- 0x08031E6A (sub_8031DD8) [Code_Near_Call]
;   <- 0x08065352 (sub_806533C) [Code_Near_Call]
;   <- 0x08066B90 (sub_8066AB6) [Code_Near_Call]
; Callees (5):
;   -> 0x08033318 (sub_8033318) [Code_Near_Call]
;   -> 0x080333F0 (sub_80333F0) [Code_Near_Call]
;   -> 0x0803350C (sub_803350C) [Code_Near_Call]
;   -> 0x08033356 (sub_8033356) [Code_Near_Call]
;   -> 0x0803340E (sub_803340E) [Code_Near_Call]
; ============================================================================

sub_8031584:
  ; XREF IN: 0x08030E9C(Code_Near_Call), 0x08030F3C(Code_Near_Call), 0x0803104A(Code_Near_Call), 0x08031E56(Code_Near_Call), 0x08031E6A(Code_Near_Call), 0x08065352(Code_Near_Call), 0x08066B90(Code_Near_Call)
  08031584  70B5              PUSH    {R4-R6,LR}
  08031586  0024              MOVS    R4, #0
  08031588  01F0C6FE          BL      sub_8033318  ; XREF OUT: 0x08033318:sub_8033318
  0803158C  0500              MOVS    R5, R0
  0803158E  24D4              BMI     loc_80315DA  ; XREF OUT: 0x080315DA:loc_80315DA
  08031590  1348              LDR     R0, =off_8066FA4  ; XREF OUT: 0x080315E0:off_80315E0, 0x08066FA4:off_8066FA4
  08031592  4069              LDR     R0, [R0,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08031594  50F82560          LDR.W   R6, [R0,R5,LSL#2]
  08031598  01F02AFF          BL      sub_80333F0  ; XREF OUT: 0x080333F0:sub_80333F0
  0803159C  B079              LDRB    R0, [R6,#6]
  0803159E  1028              CMP     R0, #0x10
  080315A0  08BF              IT EQ
  080315A2  6FF02804          MOVEQ   R4, #0xFFFFFFD7
  080315A6  14D0              BEQ     loc_80315D2  ; XREF OUT: 0x080315D2:loc_80315D2
  080315A8  00F04401          AND.W   R1, R0, #0x44 ; 'D'
  080315AC  4429              CMP     R1, #0x44 ; 'D'
  080315AE  09D1              BNE     loc_80315C4  ; XREF OUT: 0x080315C4:loc_80315C4
  080315B0  0006              LSLS    R0, R0, #0x18
  080315B2  44BF              ITT MI
  080315B4  E8B2              UXTBMI  R0, R5
  080315B6  01F0A9FF          BLMI    sub_803350C  ; XREF OUT: 0x0803350C:sub_803350C
  080315BA  E9B2              UXTB    R1, R5
  080315BC  3046              MOV     R0, R6
  080315BE  01F0CAFE          BL      sub_8033356  ; XREF OUT: 0x08033356:sub_8033356
  080315C2  06E0              B       loc_80315D2  ; XREF OUT: 0x080315D2:loc_80315D2
loc_80315C4:
  ; XREF IN: 0x080315AE(Code_Near_Jump)
  080315C4  B07A              LDRB    R0, [R6,#0xA]
  080315C6  FF28              CMP     R0, #0xFF
  080315C8  0EBF              ITEE EQ
  080315CA  6FF02A04          MOVEQ   R4, #0xFFFFFFD5
  080315CE  401C              ADDNE   R0, R0, #1
  080315D0  B072              STRBNE  R0, [R6,#0xA]
loc_80315D2:
  ; XREF IN: 0x080315A6(Code_Near_Jump), 0x080315C2(Code_Near_Jump)
  080315D2  2046              MOV     R0, R4
  080315D4  01F01BFF          BL      sub_803340E  ; XREF OUT: 0x0803340E:sub_803340E
  080315D8  0546              MOV     R5, R0
loc_80315DA:
  ; XREF IN: 0x0803158E(Code_Near_Jump)
  080315DA  2846              MOV     R0, R5
  080315DC  70BD              POP     {R4-R6,PC}
