; ============================================================================
; Function: sub_FFF3A1F7
; Address:  0xFFF3A1F7 - 0xFFF3A224 (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F781 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F88D (sub_FFF0F85A) [Code_Near_Call]
; ============================================================================

sub_FFF3A1F7:
  ; XREF IN: 0xFFF0F781(Code_Near_Call), 0xFFF0F88D(Code_Near_Call)
  FFF3A1F7  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3A1FD  6601              mov.l   #0, r1
  FFF3A1FF  F456              btst    #6, [r5].b
  FFF3A201  201F              beq.b   loc_FFF3A220  ; XREF OUT: 0xFFF3A220:loc_FFF3A220
  FFF3A203  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A209  F456              btst    #6, [r5].b
  FFF3A20B  2015              beq.b   loc_FFF3A220  ; XREF OUT: 0xFFF3A220:loc_FFF3A220
  FFF3A20D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A213  595432            movu.b  32h[r5], r4
  FFF3A216  FDD945            shll    #19h, r4, r5
  FFF3A219  69C5              shlr    #1Ch, r5
  FFF3A21B  6435              and     #3, r5
  FFF3A21D  6125              cmp     #2, r5
  FFF3A21F  1C                bne.s   loc_FFF3A223  ; XREF OUT: 0xFFF3A223:loc_FFF3A223
loc_FFF3A220:
  ; XREF IN: 0xFFF3A201(Code_Near_Jump), 0xFFF3A20B(Code_Near_Jump)
  FFF3A220  6611              mov.l   #1, r1
  FFF3A222  02                rts
loc_FFF3A223:
  ; XREF IN: 0xFFF3A21F(Code_Near_Jump)
  FFF3A223  02                rts
