; ============================================================================
; Function: sub_FFF662DF
; Address:  0xFFF662DF - 0xFFF6631E (size=63 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF66466 (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF684B9 (sub_FFF6846E) [Code_Near_Call]
;   <- 0xFFF6AFD9 (sub_FFF6AFB8) [Code_Near_Call]
; ============================================================================

sub_FFF662DF:
  ; XREF IN: 0xFFF66466(Code_Near_Call), 0xFFF684B9(Code_Near_Call), 0xFFF6AFD9(Code_Near_Call)
  FFF662DF  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF662E5  7545FF            mov.l   #-1, r5
  FFF662E8  FB32351C0100      mov.l   #byte_11C35, r3  ; XREF OUT: 0x00011C35:byte_11C35
  FFF662EE  F84401            mov.b   #1, [r4]
  FFF662F1  FB42341C0100      mov.l   #byte_11C34, r4  ; XREF OUT: 0x00011C34:byte_11C34
  FFF662F7  C335              mov.b   r5, [r3]
  FFF662F9  FB32381C0100      mov.l   #byte_11C38, r3  ; XREF OUT: 0x00011C38:byte_11C38
  FFF662FF  C345              mov.b   r5, [r4]
  FFF66301  F83400            mov.b   #0, [r3]
  FFF66304  FB32141C0100      mov.l   #byte_11C14, r3  ; XREF OUT: 0x00011C14:byte_11C14
  FFF6630A  FB42151C0100      mov.l   #byte_11C15, r4  ; XREF OUT: 0x00011C15:byte_11C15
  FFF66310  C335              mov.b   r5, [r3]
  FFF66312  C345              mov.b   r5, [r4]
  FFF66314  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF6631A  F84400            mov.b   #0, [r4]
  FFF6631D  02                rts
