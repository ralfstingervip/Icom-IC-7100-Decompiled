; ============================================================================
; Function: sub_FFF22189
; Address:  0xFFF22189 - 0xFFF221A1 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2210B (sub_FFF220DD) [Code_Near_Call]
;   <- 0xFFF22176 (sub_FFF22147) [Code_Near_Call]
; ============================================================================

sub_FFF22189:
  ; XREF IN: 0xFFF2210B(Code_Near_Call), 0xFFF22176(Code_Near_Call)
  FFF22189  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2218F  B94D              movu.w  0Ah[r4], r5
  FFF22191  6601              mov.l   #0, r1
  FFF22193  755516            cmp     #16h, r5
  FFF22196  1C                bne.s   loc_FFF2219A  ; XREF OUT: 0xFFF2219A:loc_FFF2219A
  FFF22197  6611              mov.l   #1, r1
  FFF22199  02                rts
loc_FFF2219A:
  ; XREF IN: 0xFFF22196(Code_Near_Jump)
  FFF2219A  755529            cmp     #29h, r5 ; ')'
  FFF2219D  1B                bne.s   loc_FFF221A0  ; XREF OUT: 0xFFF221A0:loc_FFF221A0
  FFF2219E  6621              mov.l   #2, r1
loc_FFF221A0:
  ; XREF IN: 0xFFF2219D(Code_Near_Jump)
  FFF221A0  02                rts
