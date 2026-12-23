; ============================================================================
; Function: sub_80450D0
; Address:  0x080450D0 - 0x080450E2 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0x080450A0 (sub_8045096) [Code_Near_Call]
; Callees (2):
;   -> 0x08040E72 (sub_8040E72) [Code_Near_Call]
;   -> 0x08040E7C (sub_8040E7C) [Code_Near_Call]
; ============================================================================

sub_80450D0:
  ; XREF IN: 0x080450A0(Code_Near_Call)
  080450D0  80B5              PUSH    {R7,LR}
  080450D2  FBF7CEFE          BL      sub_8040E72  ; XREF OUT: 0x08040E72:sub_8040E72
  080450D6  10B9              CBNZ    R0, loc_80450DE  ; XREF OUT: 0x080450DE:loc_80450DE
  080450D8  0120              MOVS    R0, #1
  080450DA  FBF7CFFE          BL      sub_8040E7C  ; XREF OUT: 0x08040E7C:sub_8040E7C
loc_80450DE:
  ; XREF IN: 0x080450D6(Code_Near_Jump)
  080450DE  0020              MOVS    R0, #0
  080450E0  02BD              POP     {R1,PC}
