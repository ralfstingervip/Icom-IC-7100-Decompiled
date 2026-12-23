; ============================================================================
; Function: sub_80333F0
; Address:  0x080333F0 - 0x0803340E (size=30 bytes, chunks=1)
; Callers (7):
;   <- 0x08031598 (sub_8031584) [Code_Near_Call]
;   <- 0x08032DEE (sub_8032DC8) [Code_Near_Call]
;   <- 0x080335A2 (sub_8033536) [Code_Near_Call]
;   <- 0x080409E0 (sub_80409A8) [Code_Near_Call]
;   <- 0x08040BF2 (sub_8040BD8) [Code_Near_Call]
;   <- 0x08066CD6 (sub_8066C8C) [Code_Near_Call]
;   <- 0x08066FE8 (sub_8066FC0) [Code_Near_Call]
; Callees (3):
;   -> 0x08040E86 (sub_8040E86) [Code_Near_Call]
;   -> 0x08040E72 (sub_8040E72) [Code_Near_Call]
;   -> 0x08040E8C (sub_8040E8C) [Code_Near_Call]
; ============================================================================

sub_80333F0:
  ; XREF IN: 0x08031598(Code_Near_Call), 0x08032DEE(Code_Near_Call), 0x080335A2(Code_Near_Call), 0x080409E0(Code_Near_Call), 0x08040BF2(Code_Near_Call), 0x08066CD6(Code_Near_Call), 0x08066FE8(Code_Near_Call)
  080333F0  70B5              PUSH    {R4-R6,LR}
  080333F2  0DF048FD          BL      sub_8040E86  ; XREF OUT: 0x08040E86:sub_8040E86
  080333F6  0446              MOV     R4, R0
  080333F8  0DF03BFD          BL      sub_8040E72  ; XREF OUT: 0x08040E72:sub_8040E72
  080333FC  0546              MOV     R5, R0
  080333FE  144E              LDR     R6, =dword_20013440  ; XREF OUT: 0x08033450:off_8033450, 0x20013440:dword_20013440
  08033400  F069              LDR     R0, [R6,#(dword_2001345C - 0x20013440)]  ; XREF OUT: 0x2001345C:dword_2001345C
  08033402  0DF043FD          BL      sub_8040E8C  ; XREF OUT: 0x08040E8C:sub_8040E8C
  08033406  45EA0400          ORR.W   R0, R5, R4
  0803340A  3071              STRB    R0, [R6,#(word_20013444 - 0x20013440)]  ; XREF OUT: 0x20013444:word_20013444
  0803340C  70BD              POP     {R4-R6,PC}
