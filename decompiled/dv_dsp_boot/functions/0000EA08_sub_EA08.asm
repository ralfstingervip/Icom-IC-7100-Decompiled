; ============================================================================
; Function: sub_EA08
; Address:  0x0000EA08 - 0x0000EA2B (size=35 bytes, chunks=1)
; Callers (4):
;   <- 0x0000EA8D (sub_EA2B) [Code_Near_Call]
;   <- 0x0000EAB2 (sub_EA2B) [Code_Near_Call]
;   <- 0x0000EADE (sub_EA2B) [Code_Near_Call]
;   <- 0x0000EB46 (sub_EA2B) [Code_Near_Call]
; Callees (1):
;   -> 0x0000EDB2 (sub_EDB2) [Code_Near_Call]
; ============================================================================

sub_EA08:
  ; XREF IN: 0x0000EA8D(Code_Near_Call), 0x0000EAB2(Code_Near_Call), 0x0000EADE(Code_Near_Call), 0x0000EB46(Code_Near_Call)
  0000EA08  4EFF              aadd    #-1, SP
  0000EA0A  7A00000A          mov     #0 << #16, AC0
  0000EA0E  7DFFFF14          and     #0FFFFh, T0, AC1
  0000EA12  7E799600          or      #7996h, AC0, AC0
  0000EA16  2410              add     AC1, AC0
  0000EA18  900B              mov     AC0, XAR3
  0000EA1A  A061              mov     *AR3, AC0
  0000EA1C  18FF50            and     #0FFh, AC0, T1
  0000EA1F  76FF0040          bfxtr   #0FF00h, AC0, T0
  0000EA23  6C00EDB2          call    sub_EDB2  ; XREF OUT: 0x0000EDB2:sub_EDB2
  0000EA27  4E01              aadd    #1, SP
  0000EA29  4804              ret
