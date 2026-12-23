; ============================================================================
; Function: sub_FFF2B044
; Address:  0xFFF2B044 - 0xFFF2B05E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2B062 (sub_FFF2B05E) [Code_Near_Call]
; ============================================================================

sub_FFF2B044:
  ; XREF IN: 0xFFF2B062(Code_Near_Call)
  FFF2B044  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2B04A  59554C            movu.b  4Ch[r5], r5
  FFF2B04D  FB12C8B90000      mov.l   #byte_B9C8, r1  ; XREF OUT: 0x0000B9C8:byte_B9C8
  FFF2B053  63E5              mul     #0Eh, r5
  FFF2B055  4B51              add     r5, r1
  FFF2B057  66E3              mov.l   #0Eh, r3
  FFF2B059  6602              mov.l   #0, r2
  FFF2B05B  7F88              sstr.b
  FFF2B05D  02                rts
