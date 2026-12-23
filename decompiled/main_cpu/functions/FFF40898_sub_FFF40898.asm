; ============================================================================
; Function: sub_FFF40898
; Address:  0xFFF40898 - 0xFFF408B3 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4080B (sub_FFF407F8) [Code_Near_Call]
;   <- 0xFFF40B1B (sub_FFF40A98) [Code_Near_Call]
; ============================================================================

sub_FFF40898:
  ; XREF IN: 0xFFF4080B(Code_Near_Call), 0xFFF40B1B(Code_Near_Call)
  FFF40898  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF4089E  6603              mov.l   #0, r3
  FFF408A0  D353              mov.w   r3, [r5]
  FFF408A2  A05B              mov.l   r3, 4[r5]
  FFF408A4  9153              mov.w   r3, 8[r5]
  FFF408A6  62A5              add     #0Ah, r5
  FFF408A8  754444            mov.l   #44h, r4 ; 'D'
loc_FFF408AB:
  ; XREF IN: 0xFFF408B0(Code_Near_Jump)
  FFF408AB  FD2053            mov.b   r3, [r5+]
  FFF408AE  6014              sub     #1, r4
  FFF408B0  21FB              bne.b   loc_FFF408AB  ; XREF OUT: 0xFFF408AB:loc_FFF408AB
  FFF408B2  02                rts
