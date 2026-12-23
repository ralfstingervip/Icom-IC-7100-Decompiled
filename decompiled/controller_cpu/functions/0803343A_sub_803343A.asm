; ============================================================================
; Function: sub_803343A
; Address:  0x0803343A - 0x0803344C (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0x080332AE (sub_80332A0) [Code_Near_Call]
;   <- 0x080332D4 (sub_80332A0) [Code_Near_Call]
; Callees (1):
;   -> 0x08040E8C (sub_8040E8C) [Code_Near_Call]
; ============================================================================

sub_803343A:
  ; XREF IN: 0x080332AE(Code_Near_Call), 0x080332D4(Code_Near_Call)
  0803343A  80B5              PUSH    {R7,LR}
  0803343C  0128              CMP     R0, #1
  0803343E  06BF              ITTE EQ
  08033440  0348              LDREQ   R0, =dword_20013440  ; XREF OUT: 0x08033450:off_8033450, 0x20013440:dword_20013440
  08033442  C069              LDREQ   R0, [R0,#(dword_2001345C - 0x20013440)]  ; XREF OUT: 0x2001345C:dword_2001345C
  08033444  0020              MOVNE   R0, #0
  08033446  0DF021FD          BL      sub_8040E8C  ; XREF OUT: 0x08040E8C:sub_8040E8C
  0803344A  01BD              POP     {R0,PC}
