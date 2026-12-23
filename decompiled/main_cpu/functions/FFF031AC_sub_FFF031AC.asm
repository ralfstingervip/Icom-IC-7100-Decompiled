; ============================================================================
; Function: sub_FFF031AC
; Address:  0xFFF031AC - 0xFFF031E8 (size=60 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF037D4 (sub_FFF037BC) [Code_Near_Call]
;   <- 0xFFF104F1 (sub_FFF104E2) [Code_Near_Call]
; ============================================================================

sub_FFF031AC:
  ; XREF IN: 0xFFF037D4(Code_Near_Call), 0xFFF104F1(Code_Near_Call)
  FFF031AC  5B11              movu.b  r1, r1
  FFF031AE  6602              mov.l   #0, r2
  FFF031B0  6101              cmp     #0, r1
  FFF031B2  2020              beq.b   loc_FFF031D2  ; XREF OUT: 0xFFF031D2:loc_FFF031D2
  FFF031B4  6111              cmp     #1, r1
  FFF031B6  212F              bne.b   loc_FFF031E5  ; XREF OUT: 0xFFF031E5:loc_FFF031E5
  FFF031B8  FB12102C0000      mov.l   #byte_2C10, r1  ; XREF OUT: 0x00002C10:byte_2C10
  FFF031BE  B895              movu.w  4[r1], r5
  FFF031C0  FB4242CCF7FF      mov.l   #unk_FFF7CC42, r4  ; XREF OUT: 0xFFF7CC42:unk_FFF7CC42
  FFF031C6  6C35              shll    #3, r5
  FFF031C8  FEC545            movu.b  [r5, r4], r5
  FFF031CB  61A5              cmp     #0Ah, r5
  FFF031CD  15                beq.s   loc_FFF031D2  ; XREF OUT: 0xFFF031D2:loc_FFF031D2
  FFF031CE  61C5              cmp     #0Ch, r5
  FFF031D0  2115              bne.b   loc_FFF031E5  ; XREF OUT: 0xFFF031E5:loc_FFF031E5
loc_FFF031D2:
  ; XREF IN: 0xFFF031B2(Code_Near_Jump), 0xFFF031CD(Code_Near_Jump)
  FFF031D2  FB12102C0000      mov.l   #byte_2C10, r1  ; XREF OUT: 0x00002C10:byte_2C10
  FFF031D8  B893              movu.w  4[r1], r3
  FFF031DA  FB5242CCF7FF      mov.l   #unk_FFF7CC42, r5  ; XREF OUT: 0xFFF7CC42:unk_FFF7CC42
  FFF031E0  6C33              shll    #3, r3
  FFF031E2  FEC352            movu.b  [r3, r5], r2
loc_FFF031E5:
  ; XREF IN: 0xFFF031B6(Code_Near_Jump), 0xFFF031D0(Code_Near_Jump)
  FFF031E5  EF21              mov.l   r2, r1
  FFF031E7  02                rts
