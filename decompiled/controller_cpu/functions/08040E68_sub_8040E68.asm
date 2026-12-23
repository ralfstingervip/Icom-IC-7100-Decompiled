; ============================================================================
; Function: sub_8040E68
; Address:  0x08040E68 - 0x08040E72 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x08067042 (sub_8066FC0) [Code_Near_Call]
; Callees (2):
;   -> 0x08040BB4 (sub_8040BB4) [Code_Near_Call]
;   -> 0x08040C7A (sub_8040C7A) [Code_Near_Jump]
; ============================================================================

sub_8040E68:
  ; XREF IN: 0x08067042(Code_Near_Call)
  08040E68  124B              LDR     R3, =0x20014000  ; XREF OUT: 0x08040EB4:dword_8040EB4
  08040E6A  9D46              MOV     SP, R3
  08040E6C  FFF7A2FE          BL      sub_8040BB4  ; XREF OUT: 0x08040BB4:sub_8040BB4
  08040E70  03E7              B       sub_8040C7A  ; XREF OUT: 0x08040C7A:sub_8040C7A
