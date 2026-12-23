; ============================================================================
; Function: sub_FFF04C5B
; Address:  0xFFF04C5B - 0xFFF04C68 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C890 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF04C5B:
  ; XREF IN: 0xFFF1C890(Code_Near_Call)
  FFF04C5B  FB12B2C10000      mov.l   #byte_C1B2, r1  ; XREF OUT: 0x0000C1B2:byte_C1B2
  FFF04C61  66E3              mov.l   #0Eh, r3
  FFF04C63  6602              mov.l   #0, r2
  FFF04C65  7F88              sstr.b
  FFF04C67  02                rts
