; ============================================================================
; Function: sub_FFF48087
; Address:  0xFFF48087 - 0xFFF480C4 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47B98 (sub_FFF47B13) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF442F7 (sub_FFF442F7) [Code_Near_Call]
;   -> 0xFFF46690 (sub_FFF46690) [Code_Near_Call]
; ============================================================================

sub_FFF48087:
  ; XREF IN: 0xFFF47B98(Code_Near_Call)
  FFF48087  7EA6              push.l  r6
  FFF48089  FB424EE20000      mov.l   #byte_E24E, r4  ; XREF OUT: 0x0000E24E:byte_E24E
  FFF4808F  B245              movu.b  8[r4], r5
  FFF48091  6606              mov.l   #0, r6
  FFF48093  75552C            cmp     #2Ch, r5 ; ','
  FFF48096  2127              bne.b   loc_FFF480BD  ; XREF OUT: 0xFFF480BD:loc_FFF480BD
  FFF48098  B74D              movu.b  1Dh[r4], r5
  FFF4809A  61D5              cmp     #0Dh, r5
  FFF4809C  17                beq.s   loc_FFF480A3  ; XREF OUT: 0xFFF480A3:loc_FFF480A3
  FFF4809D  B7C5              movu.b  1Eh[r4], r5
  FFF4809F  61A5              cmp     #0Ah, r5
  FFF480A1  211C              bne.b   loc_FFF480BD  ; XREF OUT: 0xFFF480BD:loc_FFF480BD
loc_FFF480A3:
  ; XREF IN: 0xFFF4809C(Code_Near_Jump)
  FFF480A3  EF41              mov.l   r4, r1
  FFF480A5  6682              mov.l   #8, r2
  FFF480A7  0550C2FF          bsr.a   sub_FFF442F7  ; XREF OUT: 0xFFF442F7:sub_FFF442F7
  FFF480AB  6101              cmp     #0, r1
  FFF480AD  2110              bne.b   loc_FFF480BD  ; XREF OUT: 0xFFF480BD:loc_FFF480BD
  FFF480AF  FB1257E20000      mov.l   #byte_E257, r1  ; XREF OUT: 0x0000E257:byte_E257
  FFF480B5  754214            mov.l   #14h, r2
  FFF480B8  05D8E5FF          bsr.a   sub_FFF46690  ; XREF OUT: 0xFFF46690:sub_FFF46690
  FFF480BC  0B                bra.s   loc_FFF480BF  ; XREF OUT: 0xFFF480BF:loc_FFF480BF
loc_FFF480BD:
  ; XREF IN: 0xFFF48096(Code_Near_Jump), 0xFFF480A1(Code_Near_Jump), 0xFFF480AD(Code_Near_Jump)
  FFF480BD  6616              mov.l   #1, r6
loc_FFF480BF:
  ; XREF IN: 0xFFF480BC(Code_Near_Jump)
  FFF480BF  EF61              mov.l   r6, r1
  FFF480C1  3F6601            rtsd    #4, r6-r6
