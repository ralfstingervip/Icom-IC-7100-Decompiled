; ============================================================================
; Function: sub_FFF6AE82
; Address:  0xFFF6AE82 - 0xFFF6AEFD (size=123 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F280: 'C:\\IC-7100\\Setting'
; ============================================================================

sub_FFF6AE82:
  ; XREF IN: 0xFFF7FB58(Data_Offset)
  FFF6AE82  6E67              pushm   r6-r7
  FFF6AE84  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6AE8A  EC45              mov.l   [r4], r5
  FFF6AE8C  6105              cmp     #0, r5
  FFF6AE8E  2B6C              ble.b   loc_FFF6AEFA  ; XREF OUT: 0xFFF6AEFA:loc_FFF6AEFA
  FFF6AE90  FBF2581C0100      mov.l   #byte_11C58, r15  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6AE96  58F5              movu.b  [r15], r5
  FFF6AE98  6105              cmp     #0, r5
  FFF6AE9A  2160              bne.b   loc_FFF6AEFA  ; XREF OUT: 0xFFF6AEFA:loc_FFF6AEFA
  FFF6AE9C  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF6AEA2  5C45              movu.w  [r4], r5
  FFF6AEA4  FB6260130000      mov.l   #byte_1360, r6  ; XREF OUT: 0x00001360:byte_1360
  FFF6AEAA  6435              and     #3, r5
  FFF6AEAC  751530            mul     #30h, r5 ; '0'
  FFF6AEAF  4B56              add     r5, r6
  FFF6AEB1  FB72591C0100      mov.l   #byte_11C59, r7  ; XREF OUT: 0x00011C59:byte_11C59
  FFF6AEB7  B563              movu.b  14h[r6], r3
  FFF6AEB9  EF71              mov.l   r7, r1
  FFF6AEBB  EF62              mov.l   r6, r2
  FFF6AEBD  7F8F              smovf
  FFF6AEBF  6604              mov.l   #0, r4
  FFF6AEC1  B565              movu.b  14h[r6], r5
  FFF6AEC3  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6AEC9  FE0574            mov.b   r4, [r5, r7]
  FFF6AECC  FB2280F2F9FF      mov.l   #aCIc7100Setting, r2; "C:\\IC-7100\\Setting"  ; XREF OUT: 0xFFF9F280:aCIc7100Setting
  FFF6AED2  754312            mov.l   #12h, r3
  FFF6AED5  7F8F              smovf
  FFF6AED7  FB52831C0100      mov.l   #byte_11C83, r5  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6AEDD  3CD25C            mov.b   #5Ch, 12h[r5] ; '\'
  FFF6AEE0  715113            add     #13h, r5, r1
  FFF6AEE3  EF72              mov.l   r7, r2
  FFF6AEE5  754314            mov.l   #14h, r3
  FFF6AEE8  7F8F              smovf
  FFF6AEEA  FBF2581C0100      mov.l   #byte_11C58, r15  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6AEF0  F8F431            mov.b   #31h, [r15] ; '1'
  FFF6AEF3  754174            mov.l   #74h, r1 ; 't'
  FFF6AEF6  05F711FD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6AEFA:
  ; XREF IN: 0xFFF6AE8E(Code_Near_Jump), 0xFFF6AE9A(Code_Near_Jump)
  FFF6AEFA  3F6702            rtsd    #8, r6-r7
