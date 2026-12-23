; ============================================================================
; Function: sub_FFF3743C
; Address:  0xFFF3743C - 0xFFF3747D (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF21AA5 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41C0C (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3743C:
  ; XREF IN: 0xFFF21AA5(Code_Near_Call), 0xFFF41C0C(Code_Near_Call)
  FFF3743C  FB22AC070000      mov.l   #byte_7AC, r2  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37442  5825              movu.b  [r2], r5
  FFF37444  6105              cmp     #0, r5
  FFF37446  2036              beq.b   loc_FFF3747C  ; XREF OUT: 0xFFF3747C:loc_FFF3747C
  FFF37448  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3744E  F456              btst    #6, [r5].b
  FFF37450  FCDB52            scgeu.l r5
  FFF37453  5B14              movu.b  r1, r4
  FFF37455  EF53              mov.l   r5, r3
  FFF37457  6104              cmp     #0, r4
  FFF37459  17                beq.s   loc_FFF37460  ; XREF OUT: 0xFFF37460:loc_FFF37460
  FFF3745A  6114              cmp     #1, r4
  FFF3745C  2011              beq.b   loc_FFF3746D  ; XREF OUT: 0xFFF3746D:loc_FFF3746D
  FFF3745E  2E1E              bra.b   loc_FFF3747C  ; XREF OUT: 0xFFF3747C:loc_FFF3747C
loc_FFF37460:
  ; XREF IN: 0xFFF37459(Code_Near_Jump)
  FFF37460  592598            movu.b  98h[r2], r5
  FFF37463  6115              cmp     #1, r5
  FFF37465  2014              beq.b   loc_FFF37479  ; XREF OUT: 0xFFF37479:loc_FFF37479
  FFF37467  6125              cmp     #2, r5
  FFF37469  200D              beq.b   loc_FFF37476  ; XREF OUT: 0xFFF37476:loc_FFF37476
  FFF3746B  2E11              bra.b   loc_FFF3747C  ; XREF OUT: 0xFFF3747C:loc_FFF3747C
loc_FFF3746D:
  ; XREF IN: 0xFFF3745C(Code_Near_Jump)
  FFF3746D  592599            movu.b  99h[r2], r5
  FFF37470  6115              cmp     #1, r5
  FFF37472  17                beq.s   loc_FFF37479  ; XREF OUT: 0xFFF37479:loc_FFF37479
  FFF37473  6125              cmp     #2, r5
  FFF37475  1F                bne.s   loc_FFF3747C  ; XREF OUT: 0xFFF3747C:loc_FFF3747C
loc_FFF37476:
  ; XREF IN: 0xFFF37469(Code_Near_Jump)
  FFF37476  6103              cmp     #0, r3
  FFF37478  14                beq.s   loc_FFF3747C  ; XREF OUT: 0xFFF3747C:loc_FFF3747C
loc_FFF37479:
  ; XREF IN: 0xFFF37465(Code_Near_Jump), 0xFFF37472(Code_Near_Jump)
  FFF37479  3865FF            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF3747C:
  ; XREF IN: 0xFFF37446(Code_Near_Jump), 0xFFF3745E(Code_Near_Jump), 0xFFF3746B(Code_Near_Jump), 0xFFF37475(Code_Near_Jump), 0xFFF37478(Code_Near_Jump)
  FFF3747C  02                rts
