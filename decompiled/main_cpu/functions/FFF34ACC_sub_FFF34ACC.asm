; ============================================================================
; Function: sub_FFF34ACC
; Address:  0xFFF34ACC - 0xFFF34B41 (size=117 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6505E (sub_FFF6505E) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EBE9: '.icf'
; ============================================================================

sub_FFF34ACC:
  ; XREF IN: 0xFFF85CD4(Data_Offset)
  FFF34ACC  6E69              pushm   r6-r9
  FFF34ACE  EF18              mov.l   r1, r8
  FFF34AD0  FB1254050000      mov.l   #byte_554, r1  ; XREF OUT: 0x00000554:byte_554
  FFF34AD6  EF27              mov.l   r2, r7
  FFF34AD8  FB92591C0100      mov.l   #byte_11C59, r9  ; XREF OUT: 0x00011C59:byte_11C59
  FFF34ADE  05800503          bsr.a   sub_FFF6505E  ; XREF OUT: 0xFFF6505E:sub_FFF6505E
  FFF34AE2  719613            add     #13h, r9, r6
  FFF34AE5  6101              cmp     #0, r1
  FFF34AE7  2016              beq.b   loc_FFF34AFD  ; XREF OUT: 0xFFF34AFD:loc_FFF34AFD
  FFF34AE9  F87401            mov.b   #1, [r7]
  FFF34AEC  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF34AF2  5845              movu.b  [r4], r5
  FFF34AF4  6105              cmp     #0, r5
  FFF34AF6  2115              bne.b   loc_FFF34B0B  ; XREF OUT: 0xFFF34B0B:loc_FFF34B0B
  FFF34AF8  F8440A            mov.b   #0Ah, [r4]
  FFF34AFB  2E10              bra.b   loc_FFF34B0B  ; XREF OUT: 0xFFF34B0B:loc_FFF34B0B
loc_FFF34AFD:
  ; XREF IN: 0xFFF34AE7(Code_Near_Jump)
  FFF34AFD  6603              mov.l   #0, r3
  FFF34AFF  6612              mov.l   #1, r2
  FFF34B01  754126            mov.l   #26h, r1 ; '&'
  FFF34B04  05AAC4FD          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF34B08  F87402            mov.b   #2, [r7]
loc_FFF34B0B:
  ; XREF IN: 0xFFF34AF6(Code_Near_Jump), 0xFFF34AFB(Code_Near_Jump)
  FFF34B0B  EF91              mov.l   r9, r1
  FFF34B0D  754314            mov.l   #14h, r3
  FFF34B10  754220            mov.l   #20h, r2 ; ' '
  FFF34B13  7F88              sstr.b
  FFF34B15  EF91              mov.l   r9, r1
  FFF34B17  66F3              mov.l   #0Fh, r3
  FFF34B19  EF82              mov.l   r8, r2
  FFF34B1B  7F8F              smovf
  FFF34B1D  0B                bra.s   loc_FFF34B20  ; XREF OUT: 0xFFF34B20:loc_FFF34B20
loc_FFF34B1E:
  ; XREF IN: 0xFFF34B25(Code_Near_Jump)
  FFF34B1E  6016              sub     #1, r6
loc_FFF34B20:
  ; XREF IN: 0xFFF34B1D(Code_Near_Jump)
  FFF34B20  5865              movu.b  [r6], r5
  FFF34B22  755520            cmp     #20h, r5 ; ' '
  FFF34B25  20F9              beq.b   loc_FFF34B1E  ; XREF OUT: 0xFFF34B1E:loc_FFF34B1E
  FFF34B27  6216              add     #1, r6
  FFF34B29  FB42E9EBF9FF      mov.l   #aIcf, r4; ".icf"  ; XREF OUT: 0xFFF9EBE9:aIcf
  FFF34B2F  E046              mov.l   [r4], [r6]
  FFF34B31  6601              mov.l   #0, r1
  FFF34B33  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF34B39  3C6400            mov.b   #0, 4[r6]
  FFF34B3C  D341              mov.w   r1, [r4]
  FFF34B3E  3F6904            rtsd    #10h, r6-r9
