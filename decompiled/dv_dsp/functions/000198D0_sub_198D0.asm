; ============================================================================
; Function: sub_198D0
; Address:  0x000198D0 - 0x0001991B (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0x00019A46 (_c_int00) [Code_Near_Call]
; Callees (1):
;   -> 0x0001638A (sub_1638A) [Code_Near_Call]
; ============================================================================

sub_198D0:
  ; XREF IN: 0x00019A46(Code_Near_Call)
  000198D0  7AFFFF0A          mov     #-1 << #16, AC0
  000198D4  7AFFFF1A          mov     #-1 << #16, AC1
  000198D8  7EFFFF00          or      #0FFFFh, AC0, AC0
  000198DC  7EFFFF11          or      #0FFFFh, AC1, AC1
  000198E0  121C04            cmpu    AC1 != AC0, TC1
  000198E3  4EFF              aadd    #-1, SP
  000198E5  20                nop
  000198E6  20                nop
  000198E7  3C04              mov     #0, T0
  000198E9  9EF4              xccpart !TC1
  000198EB  9674              xcc     !TC1
  000198ED  EC318E000000      amar    *(#IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000198F3  04741D            bcc     loc_19913, !TC1  ; XREF OUT: 0x00019913:loc_19913
  000198F6  7AFFFF0A          mov     #-1 << #16, AC0
  000198FA  7EFFFF00          or      #0FFFFh, AC0, AC0
  000198FE  900B              mov     AC0, XAR3
  00019900  7AFFFF0A          mov     #-1 << #16, AC0
  00019904  A461              mov     *AR3, T0
  00019906  7EFFFF00          or      #0FFFFh, AC0, AC0
  0001990A  900B              mov     AC0, XAR3
  0001990C  1402B4            aadd    #2, AR3
  0001990F  90B0              mov     XAR3, AC0
  00019911  9008              mov     AC0, XAR0
loc_19913:
  ; XREF IN: 0x000198F3(Code_Near_Jump)
  00019913  6C01638A          call    sub_1638A  ; XREF OUT: 0x0001638A:sub_1638A
  00019917  4E01              aadd    #1, SP
  00019919  4804              ret
