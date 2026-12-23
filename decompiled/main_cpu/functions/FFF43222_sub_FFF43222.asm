; ============================================================================
; Function: sub_FFF43222
; Address:  0xFFF43222 - 0xFFF4325D (size=59 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3CCE6 (sub_FFF3CCE6) [Code_Near_Jump]
;   <- 0xFFF4316D (sub_FFF43158) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF4320A (sub_FFF4320A) [Code_Near_Call]
; ============================================================================

sub_FFF43222:
  ; XREF IN: 0xFFF3CCE6(Code_Near_Jump), 0xFFF4316D(Code_Near_Jump)
  FFF43222  FB4219C40000      mov.l   #byte_C419, r4  ; XREF OUT: 0x0000C419:byte_C419
  FFF43228  5841              movu.b  [r4], r1
  FFF4322A  FB2236D1F8FF      mov.l   #unk_FFF8D136, r2  ; XREF OUT: 0xFFF8D136:unk_FFF8D136
  FFF43230  39DAFF            bsr.w   sub_FFF4320A  ; XREF OUT: 0xFFF4320A:sub_FFF4320A
  FFF43233  FB526A370000      mov.l   #byte_376A, r5  ; XREF OUT: 0x0000376A:byte_376A
  FFF43239  FB4219C40000      mov.l   #byte_C419, r4  ; XREF OUT: 0x0000C419:byte_C419
  FFF4323F  D351              mov.w   r1, [r5]
  FFF43241  B049              movu.b  1[r4], r1
  FFF43243  FB223CD1F8FF      mov.l   #unk_FFF8D13C, r2  ; XREF OUT: 0xFFF8D13C:unk_FFF8D13C
  FFF43249  39C1FF            bsr.w   sub_FFF4320A  ; XREF OUT: 0xFFF4320A:sub_FFF4320A
  FFF4324C  FB526C370000      mov.l   #byte_376C, r5  ; XREF OUT: 0x0000376C:byte_376C
  FFF43252  D351              mov.w   r1, [r5]
  FFF43254  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4325A  F056              bset    #6, [r5].b
  FFF4325C  02                rts
