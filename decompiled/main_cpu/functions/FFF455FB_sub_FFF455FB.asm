; ============================================================================
; Function: sub_FFF455FB
; Address:  0xFFF455FB - 0xFFF45673 (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF456FB (isr_vec_161) [Code_Near_Call]
; ============================================================================

sub_FFF455FB:
  ; XREF IN: 0xFFF456FB(Code_Near_Call)
  FFF455FB  FB5272370000      mov.l   #byte_3772, r5  ; XREF OUT: 0x00003772:byte_3772
  FFF45601  5D5330            movu.w  60h[r5], r3
  FFF45604  FB5278370000      mov.l   #byte_3778, r5  ; XREF OUT: 0x00003778:byte_3778
  FFF4560A  5854              movu.b  [r5], r4
  FFF4560C  FDC835            shll    #8, r3, r5
  FFF4560F  5745              or      r4, r5
  FFF45611  5F55              movu.w  r5, r5
  FFF45613  6611              mov.l   #1, r1
  FFF45615  7605000E          cmp     #0E00h, r5
  FFF45619  2048              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF4561B  76050204          cmp     #402h, r5
  FFF4561F  2042              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF45621  7605042C          cmp     #2C04h, r5
  FFF45625  203C              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF45627  76050603          cmp     #306h, r5
  FFF4562B  2036              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF4562D  76050808          cmp     #808h, r5
  FFF45631  2030              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF45633  76050904          cmp     #409h, r5
  FFF45637  202A              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF45639  76050B04          cmp     #40Bh, r5
  FFF4563D  2024              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF4563F  76051308          cmp     #813h, r5
  FFF45643  201E              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF45645  7605230E          cmp     #0E23h, r5
  FFF45649  2018              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF4564B  7605C003          cmp     #3C0h, r5
  FFF4564F  2012              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF45651  7605C102          cmp     #2C1h, r5
  FFF45655  200C              beq.b   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF45657  7605CC07          cmp     #7CCh, r5
  FFF4565B  16                beq.s   loc_FFF45661  ; XREF OUT: 0xFFF45661:loc_FFF45661
  FFF4565C  7605CE02          cmp     #2CEh, r5
  FFF45660  1B                bne.s   loc_FFF45663  ; XREF OUT: 0xFFF45663:loc_FFF45663
loc_FFF45661:
  ; XREF IN: 0xFFF45619(Code_Near_Jump), 0xFFF4561F(Code_Near_Jump), 0xFFF45625(Code_Near_Jump), 0xFFF4562B(Code_Near_Jump), 0xFFF45631(Code_Near_Jump), 0xFFF45637(Code_Near_Jump), 0xFFF4563D(Code_Near_Jump), 0xFFF45643(Code_Near_Jump), ... (+4)
  FFF45661  6601              mov.l   #0, r1
loc_FFF45663:
  ; XREF IN: 0xFFF45660(Code_Near_Jump)
  FFF45663  755451            cmp     #51h, r4 ; 'Q'
  FFF45666  210C              bne.b   loc_FFF45672  ; XREF OUT: 0xFFF45672:loc_FFF45672
  FFF45668  6133              cmp     #3, r3
  FFF4566A  2908              blt.b   loc_FFF45672  ; XREF OUT: 0xFFF45672:loc_FFF45672
  FFF4566C  61A3              cmp     #0Ah, r3
  FFF4566E  2A04              bgt.b   loc_FFF45672  ; XREF OUT: 0xFFF45672:loc_FFF45672
  FFF45670  6601              mov.l   #0, r1
loc_FFF45672:
  ; XREF IN: 0xFFF45666(Code_Near_Jump), 0xFFF4566A(Code_Near_Jump), 0xFFF4566E(Code_Near_Jump)
  FFF45672  02                rts
