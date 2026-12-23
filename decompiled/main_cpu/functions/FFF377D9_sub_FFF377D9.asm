; ============================================================================
; Function: sub_FFF377D9
; Address:  0xFFF377D9 - 0xFFF37820 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36931 (sub_FFF368DF) [Code_Near_Call]
; ============================================================================

sub_FFF377D9:
  ; XREF IN: 0xFFF36931(Code_Near_Call)
  FFF377D9  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF377DF  5845              movu.b  [r4], r5
  FFF377E1  6601              mov.l   #0, r1
  FFF377E3  6115              cmp     #1, r5
  FFF377E5  2038              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF377E7  6125              cmp     #2, r5
  FFF377E9  2034              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF377EB  755511            cmp     #11h, r5
  FFF377EE  202F              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF377F0  755512            cmp     #12h, r5
  FFF377F3  202A              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF377F5  755513            cmp     #13h, r5
  FFF377F8  2025              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF377FA  755514            cmp     #14h, r5
  FFF377FD  2020              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF377FF  755515            cmp     #15h, r5
  FFF37802  201B              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF37804  755516            cmp     #16h, r5
  FFF37807  2016              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF37809  755517            cmp     #17h, r5
  FFF3780C  2011              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF3780E  755518            cmp     #18h, r5
  FFF37811  200C              beq.b   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF37813  61B5              cmp     #0Bh, r5
  FFF37815  10                beq.s   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF37816  61F5              cmp     #0Fh, r5
  FFF37818  15                beq.s   loc_FFF3781D  ; XREF OUT: 0xFFF3781D:loc_FFF3781D
  FFF37819  755510            cmp     #10h, r5
  FFF3781C  1B                bne.s   loc_FFF3781F  ; XREF OUT: 0xFFF3781F:loc_FFF3781F
loc_FFF3781D:
  ; XREF IN: 0xFFF377E5(Code_Near_Jump), 0xFFF377E9(Code_Near_Jump), 0xFFF377EE(Code_Near_Jump), 0xFFF377F3(Code_Near_Jump), 0xFFF377F8(Code_Near_Jump), 0xFFF377FD(Code_Near_Jump), 0xFFF37802(Code_Near_Jump), 0xFFF37807(Code_Near_Jump), ... (+4)
  FFF3781D  6611              mov.l   #1, r1
loc_FFF3781F:
  ; XREF IN: 0xFFF3781C(Code_Near_Jump)
  FFF3781F  02                rts
