; ============================================================================
; Function: sub_FFF3BD89
; Address:  0xFFF3BD89 - 0xFFF3BDDB (size=82 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F5E2 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF2BFC9 (sub_FFF2BEFF) [Code_Near_Call]
; ============================================================================

sub_FFF3BD89:
  ; XREF IN: 0xFFF0F5E2(Code_Near_Call), 0xFFF2BFC9(Code_Near_Call)
  FFF3BD89  5F11              movu.w  r1, r1
  FFF3BD8B  6605              mov.l   #0, r5
  FFF3BD8D  755124            cmp     #24h, r1 ; '$'
  FFF3BD90  2B48              ble.b   loc_FFF3BDD8  ; XREF OUT: 0xFFF3BDD8:loc_FFF3BDD8
  FFF3BD92  7115DB            add     #-25h, r1, r5
  FFF3BD95  FB424862F8FF      mov.l   #unk_FFF86248, r4  ; XREF OUT: 0xFFF86248:unk_FFF86248
  FFF3BD9B  751518            mul     #18h, r5
  FFF3BD9E  4B54              add     r5, r4
  FFF3BDA0  B4CD              movu.b  13h[r4], r5
  FFF3BDA2  6845              shlr    #4, r5
  FFF3BDA4  755126            cmp     #26h, r1 ; '&'
  FFF3BDA7  2131              bne.b   loc_FFF3BDD8  ; XREF OUT: 0xFFF3BDD8:loc_FFF3BDD8
  FFF3BDA9  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF3BDAF  5C35              movu.w  [r3], r5
  FFF3BDB1  FB42381DF8FF      mov.l   #unk_FFF81D38, r4  ; XREF OUT: 0xFFF81D38:unk_FFF81D38
  FFF3BDB7  6C55              shll    #5, r5
  FFF3BDB9  FEC545            movu.b  [r5, r4], r5
  FFF3BDBC  6115              cmp     #1, r5
  FFF3BDBE  1D                bne.s   loc_FFF3BDC3  ; XREF OUT: 0xFFF3BDC3:loc_FFF3BDC3
  FFF3BDBF  6635              mov.l   #3, r5
  FFF3BDC1  2E17              bra.b   loc_FFF3BDD8  ; XREF OUT: 0xFFF3BDD8:loc_FFF3BDD8
loc_FFF3BDC3:
  ; XREF IN: 0xFFF3BDBE(Code_Near_Jump)
  FFF3BDC3  755512            cmp     #12h, r5
  FFF3BDC6  1D                bne.s   loc_FFF3BDCB  ; XREF OUT: 0xFFF3BDCB:loc_FFF3BDCB
  FFF3BDC7  6625              mov.l   #2, r5
  FFF3BDC9  2E0F              bra.b   loc_FFF3BDD8  ; XREF OUT: 0xFFF3BDD8:loc_FFF3BDD8
loc_FFF3BDCB:
  ; XREF IN: 0xFFF3BDC6(Code_Near_Jump)
  FFF3BDCB  755510            cmp     #10h, r5
  FFF3BDCE  15                beq.s   loc_FFF3BDD3  ; XREF OUT: 0xFFF3BDD3:loc_FFF3BDD3
  FFF3BDCF  755511            cmp     #11h, r5
  FFF3BDD2  1C                bne.s   loc_FFF3BDD6  ; XREF OUT: 0xFFF3BDD6:loc_FFF3BDD6
loc_FFF3BDD3:
  ; XREF IN: 0xFFF3BDCE(Code_Near_Jump)
  FFF3BDD3  6605              mov.l   #0, r5
  FFF3BDD5  0B                bra.s   loc_FFF3BDD8  ; XREF OUT: 0xFFF3BDD8:loc_FFF3BDD8
loc_FFF3BDD6:
  ; XREF IN: 0xFFF3BDD2(Code_Near_Jump)
  FFF3BDD6  6645              mov.l   #4, r5
loc_FFF3BDD8:
  ; XREF IN: 0xFFF3BD90(Code_Near_Jump), 0xFFF3BDA7(Code_Near_Jump), 0xFFF3BDC1(Code_Near_Jump), 0xFFF3BDC9(Code_Near_Jump), 0xFFF3BDD5(Code_Near_Jump)
  FFF3BDD8  5B51              movu.b  r5, r1
  FFF3BDDA  02                rts
