; ============================================================================
; Function: sub_FFF79CFD
; Address:  0xFFF79CFD - 0xFFF79DAC (size=175 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF79AF7 (sub_FFF79AF7) [Code_Near_Call]
;   -> 0xFFF71742 (sub_FFF71742) [Code_Near_Call]
;   -> 0xFFF7A1B8 (sub_FFF7A1B8) [Code_Near_Call]
; ============================================================================

sub_FFF79CFD:
  ; XREF IN: 0xFFF87F44(Data_Offset)
  FFF79CFD  6E68              pushm   r6-r8
  FFF79CFF  7200B0FD          add     #-250h, sp, sp
  FFF79D03  EF48              mov.l   r4, r8
  FFF79D05  EF37              mov.l   r3, r7
  FFF79D07  EF16              mov.l   r1, r6
  FFF79D09  39EEFD            bsr.w   sub_FFF79AF7  ; XREF OUT: 0xFFF79AF7:sub_FFF79AF7
  FFF79D0C  6101              cmp     #0, r1
  FFF79D0E  3B9000            bne.w   loc_FFF79D9E  ; XREF OUT: 0xFFF79D9E:loc_FFF79D9E
  FFF79D11  EF65              mov.l   r6, r5
  FFF79D13  64F5              and     #0Fh, r5
  FFF79D15  E375              mov.l   r5, [r7]
  FFF79D17  6105              cmp     #0, r5
  FFF79D19  3B8500            bne.w   loc_FFF79D9E  ; XREF OUT: 0xFFF79D9E:loc_FFF79D9E
  FFF79D1C  ED0599            mov.l   250h+arg_4[sp], r5
  FFF79D1F  F85609            mov.l   #9, [r5]
  FFF79D22  FDA465            shar    #4, r6, r5
  FFF79D25  64F5              and     #0Fh, r5
  FFF79D27  61F5              cmp     #0Fh, r5
  FFF79D29  2061              beq.b   loc_FFF79D8A  ; XREF OUT: 0xFFF79D8A:loc_FFF79D8A
  FFF79D2B  6040              sub     #4, sp
  FFF79D2D  6602              mov.l   #0, r2
  FFF79D2F  F80400            mov.b   #0, 254h+var_254[sp]
  FFF79D32  710404            add     #254h+var_250, sp, r4
  FFF79D35  6613              mov.l   #1, r3
  FFF79D37  EF21              mov.l   r2, r1
  FFF79D39  05097AFF          bsr.a   sub_FFF71742  ; XREF OUT: 0xFFF71742:sub_FFF71742
  FFF79D3D  6240              add     #4, sp
  FFF79D3F  6101              cmp     #0, r1
  FFF79D41  2964              blt.b   loc_FFF79DA5  ; XREF OUT: 0xFFF79DA5:loc_FFF79DA5
  FFF79D43  72020002          add     #250h+var_50, sp, r2
  FFF79D47  EF01              mov.l   sp, r1
  FFF79D49  056F0400          bsr.a   sub_FFF7A1B8  ; XREF OUT: 0xFFF7A1B8:sub_FFF7A1B8
  FFF79D4D  6101              cmp     #0, r1
  FFF79D4F  17                beq.s   loc_FFF79D56  ; XREF OUT: 0xFFF79D56:loc_FFF79D56
  FFF79D50  6111              cmp     #1, r1
  FFF79D52  2038              beq.b   loc_FFF79D8A  ; XREF OUT: 0xFFF79D8A:loc_FFF79D8A
  FFF79D54  2E4A              bra.b   loc_FFF79D9E  ; XREF OUT: 0xFFF79D9E:loc_FFF79D9E
loc_FFF79D56:
  ; XREF IN: 0xFFF79D4F(Code_Near_Jump)
  FFF79D56  5A050102          movu.b  250h+var_4F[sp], r5
  FFF79D5A  6115              cmp     #1, r5
  FFF79D5C  2023              beq.b   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D5E  6145              cmp     #4, r5
  FFF79D60  201F              beq.b   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D62  6165              cmp     #6, r5
  FFF79D64  201B              beq.b   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D66  61C5              cmp     #0Ch, r5
  FFF79D68  2017              beq.b   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D6A  61B5              cmp     #0Bh, r5
  FFF79D6C  2013              beq.b   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D6E  61E5              cmp     #0Eh, r5
  FFF79D70  200F              beq.b   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D72  75551B            cmp     #1Bh, r5
  FFF79D75  12                beq.s   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D76  75551C            cmp     #1Ch, r5
  FFF79D79  16                beq.s   loc_FFF79D7F  ; XREF OUT: 0xFFF79D7F:loc_FFF79D7F
  FFF79D7A  75551E            cmp     #1Eh, r5
  FFF79D7D  2121              bne.b   loc_FFF79D9E  ; XREF OUT: 0xFFF79D9E:loc_FFF79D9E
loc_FFF79D7F:
  ; XREF IN: 0xFFF79D5C(Code_Near_Jump), 0xFFF79D60(Code_Near_Jump), 0xFFF79D64(Code_Near_Jump), 0xFFF79D68(Code_Near_Jump), 0xFFF79D6C(Code_Near_Jump), 0xFFF79D70(Code_Near_Jump), 0xFFF79D75(Code_Near_Jump), 0xFFF79D79(Code_Near_Jump)
  FFF79D7F  E10883            mov.l   250h+var_44[sp], [r8]
  FFF79D82  ED0398            mov.l   250h+arg_0[sp], r3
  FFF79D85  E10384            mov.l   250h+var_40[sp], [r3]
  FFF79D88  2E11              bra.b   loc_FFF79D99  ; XREF OUT: 0xFFF79D99:loc_FFF79D99
loc_FFF79D8A:
  ; XREF IN: 0xFFF79D29(Code_Near_Jump), 0xFFF79D52(Code_Near_Jump)
  FFF79D8A  ED0398            mov.l   250h+arg_0[sp], r3
  FFF79D8D  F88600            mov.l   #0, [r8]
  FFF79D90  FB42F42B0000      mov.l   #byte_2BF4, r4  ; XREF OUT: 0x00002BF4:byte_2BF4
  FFF79D96  E14302            mov.l   8[r4], [r3]
loc_FFF79D99:
  ; XREF IN: 0xFFF79D88(Code_Near_Jump)
  FFF79D99  6601              mov.l   #0, r1
  FFF79D9B  3F6897            rtsd    #25Ch, r6-r8
loc_FFF79D9E:
  ; XREF IN: 0xFFF79D0E(Code_Near_Jump), 0xFFF79D19(Code_Near_Jump), 0xFFF79D54(Code_Near_Jump), 0xFFF79D7D(Code_Near_Jump)
  FFF79D9E  FB1AFDB9          mov.l   #-4603h, r1
  FFF79DA2  3F6897            rtsd    #25Ch, r6-r8
loc_FFF79DA5:
  ; XREF IN: 0xFFF79D41(Code_Near_Jump)
  FFF79DA5  FB1AFFB9          mov.l   #-4601h, r1
  FFF79DA9  3F6897            rtsd    #25Ch, r6-r8
