; ============================================================================
; Function: sub_FFF00E04
; Address:  0xFFF00E04 - 0xFFF00EC7 (size=195 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF01152 (sub_FFF01152) [Code_Near_Call]
;   -> 0xFFF011E1 (sub_FFF011E1) [Code_Near_Call]
;   -> 0xFFF0119F (sub_FFF0119F) [Code_Near_Call]
;   -> 0xFFF0093C (sub_FFF0093C) [Code_Near_Call]
;   -> 0xFFF00865 (sub_FFF00865) [Code_Near_Call]
;   -> 0xFFF008E1 (sub_FFF008E1) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF00E04:
  ; XREF IN: 0xFFF00618(Data_Offset)
  FFF00E04  6E6C              pushm   r6-r12
  FFF00E06  FB72B0350100      mov.l   #byte_135B0, r7  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00E0C  5873              movu.b  [r7], r3
  FFF00E0E  FBA27C340100      mov.l   #byte_1347C, r10  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00E14  7135FF            add     #-1, r3, r5
  FFF00E17  6C25              shll    #2, r5
  FFF00E19  4BA5              add     r10, r5
  FFF00E1B  E351              mov.l   r1, [r5]
  FFF00E1D  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00E23  6614              mov.l   #1, r4
  FFF00E25  FE0354            mov.b   r4, [r3, r5]
  FFF00E28  EC16              mov.l   [r1], r6
  FFF00E2A  EF19              mov.l   r1, r9
  FFF00E2C  ED1C01            mov.l   4[r1], r12
  FFF00E2F  FB12C4340100      mov.l   #byte_134C4, r1  ; XREF OUT: 0x000134C4:byte_134C4
  FFF00E35  5B62              movu.b  r6, r2
  FFF00E37  6016              sub     #1, r6
  FFF00E39  05190300          bsr.a   sub_FFF01152  ; XREF OUT: 0xFFF01152:sub_FFF01152
  FFF00E3D  5B68              movu.b  r6, r8
  FFF00E3F  FB5205360100      mov.l   #byte_13605, r5  ; XREF OUT: 0x00013605:byte_13605
  FFF00E45  FE4853            mov.b   [r8, r5], r3
  FFF00E48  EF1B              mov.l   r1, r11
  FFF00E4A  7551FF            cmp     #-1, r1
  FFF00E4D  203D              beq.b   loc_FFF00E8A  ; XREF OUT: 0xFFF00E8A:loc_FFF00E8A
  FFF00E4F  FDC2B5            shll    #2, r11, r5
  FFF00E52  4BA5              add     r10, r5
  FFF00E54  EC55              mov.l   [r5], r5
  FFF00E56  A85E              mov.l   4[r5], r6
  FFF00E58  6103              cmp     #0, r3
  FFF00E5A  2014              beq.b   loc_FFF00E6E  ; XREF OUT: 0xFFF00E6E:loc_FFF00E6E
  FFF00E5C  EF81              mov.l   r8, r1
  FFF00E5E  05830300          bsr.a   sub_FFF011E1  ; XREF OUT: 0xFFF011E1:sub_FFF011E1
  FFF00E62  EF17              mov.l   r1, r7
  FFF00E64  EF81              mov.l   r8, r1
  FFF00E66  EF62              mov.l   r6, r2
  FFF00E68  05370300          bsr.a   sub_FFF0119F  ; XREF OUT: 0xFFF0119F:sub_FFF0119F
  FFF00E6C  EF76              mov.l   r7, r6
loc_FFF00E6E:
  ; XREF IN: 0xFFF00E5A(Code_Near_Jump)
  FFF00E6E  71B101            add     #1, r11, r1
  FFF00E71  E3C6              mov.l   r6, [r12]
  FFF00E73  F89600            mov.l   #0, [r9]
  FFF00E76  754240            mov.l   #40h, r2 ; '@'
  FFF00E79  5B11              movu.b  r1, r1
  FFF00E7B  6C2B              shll    #2, r11
  FFF00E7D  05BFFAFF          bsr.a   sub_FFF0093C  ; XREF OUT: 0xFFF0093C:sub_FFF0093C
  FFF00E81  4BBA              add     r11, r10
  FFF00E83  ECA5              mov.l   [r10], r5
  FFF00E85  F85600            mov.l   #0, [r5]
  FFF00E88  2E39              bra.b   loc_FFF00EC1  ; XREF OUT: 0xFFF00EC1:loc_FFF00EC1
loc_FFF00E8A:
  ; XREF IN: 0xFFF00E4D(Code_Near_Jump)
  FFF00E8A  6103              cmp     #0, r3
  FFF00E8C  201C              beq.b   loc_FFF00EA8  ; XREF OUT: 0xFFF00EA8:loc_FFF00EA8
  FFF00E8E  FB4206360100      mov.l   #byte_13606, r4  ; XREF OUT: 0x00013606:byte_13606
  FFF00E94  FE4845            mov.b   [r8, r4], r5
  FFF00E97  6105              cmp     #0, r5
  FFF00E99  2B0F              ble.b   loc_FFF00EA8  ; XREF OUT: 0xFFF00EA8:loc_FFF00EA8
  FFF00E9B  EF81              mov.l   r8, r1
  FFF00E9D  05440300          bsr.a   sub_FFF011E1  ; XREF OUT: 0xFFF011E1:sub_FFF011E1
  FFF00EA1  E3C1              mov.l   r1, [r12]
  FFF00EA3  F89600            mov.l   #0, [r9]
  FFF00EA6  2E1B              bra.b   loc_FFF00EC1  ; XREF OUT: 0xFFF00EC1:loc_FFF00EC1
loc_FFF00EA8:
  ; XREF IN: 0xFFF00E8C(Code_Near_Jump), 0xFFF00E99(Code_Near_Jump)
  FFF00EA8  5871              movu.b  [r7], r1
  FFF00EAA  754240            mov.l   #40h, r2 ; '@'
  FFF00EAD  05B8F9FF          bsr.a   sub_FFF00865  ; XREF OUT: 0xFFF00865:sub_FFF00865
  FFF00EB1  5875              movu.b  [r7], r5
  FFF00EB3  FB12CC340100      mov.l   #byte_134CC, r1  ; XREF OUT: 0x000134CC:byte_134CC
  FFF00EB9  6015              sub     #1, r5
  FFF00EBB  5B52              movu.b  r5, r2
  FFF00EBD  0524FAFF          bsr.a   sub_FFF008E1  ; XREF OUT: 0xFFF008E1:sub_FFF008E1
loc_FFF00EC1:
  ; XREF IN: 0xFFF00E88(Code_Near_Jump), 0xFFF00EA6(Code_Near_Jump)
  FFF00EC1  6F6C              popm    r6-r12
  FFF00EC3  0408FBFF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
