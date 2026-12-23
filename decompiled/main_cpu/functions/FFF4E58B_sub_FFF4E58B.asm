; ============================================================================
; Function: sub_FFF4E58B
; Address:  0xFFF4E58B - 0xFFF4E5A6 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFE6 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF4E58B:
  ; XREF IN: 0xFFF1BFE6(Code_Near_Call)
  FFF4E58B  FB52C5D70000      mov.l   #byte_D7C5, r5  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF4E591  F05F              bclr    #7, [r5].b
  FFF4E593  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF4E599  F05E              bclr    #6, [r5].b
  FFF4E59B  5845              movu.b  [r4], r5
  FFF4E59D  FB4296D60000      mov.l   #byte_D696, r4  ; XREF OUT: 0x0000D696:byte_D696
  FFF4E5A3  C345              mov.b   r5, [r4]
  FFF4E5A5  02                rts
