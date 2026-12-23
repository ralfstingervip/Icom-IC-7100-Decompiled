; ============================================================================
; Function: sub_FFF0107E
; Address:  0xFFF0107E - 0xFFF010DA (size=92 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF01395 (sub_FFF01395) [Code_Near_Call]
;   -> 0xFFF00865 (sub_FFF00865) [Code_Near_Call]
;   -> 0xFFF013C1 (sub_FFF013C1) [Code_Near_Jump]
; ============================================================================

sub_FFF0107E:
  ; XREF IN: 0xFFF00681(Data_Offset)
  FFF0107E  6E67              pushm   r6-r7
  FFF01080  FB72B0350100      mov.l   #byte_135B0, r7  ; XREF OUT: 0x000135B0:byte_135B0
  FFF01086  5873              movu.b  [r7], r3
  FFF01088  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF0108E  6013              sub     #1, r3
  FFF01090  6C23              shll    #2, r3
  FFF01092  4B34              add     r3, r4
  FFF01094  E341              mov.l   r1, [r4]
  FFF01096  EC15              mov.l   [r1], r5
  FFF01098  A81A              mov.l   4[r1], r2
  FFF0109A  6015              sub     #1, r5
  FFF0109C  5B56              movu.b  r5, r6
  FFF0109E  FB5214360100      mov.l   #byte_13614, r5  ; XREF OUT: 0x00013614:byte_13614
  FFF010A4  FB32D3350100      mov.l   #byte_135D3, r3  ; XREF OUT: 0x000135D3:byte_135D3
  FFF010AA  FED654            movu.w  [r6, r5], r4
  FFF010AD  FEC635            movu.b  [r6, r3], r5
  FFF010B0  5F22              movu.w  r2, r2
  FFF010B2  EF1F              mov.l   r1, r15
  FFF010B4  5324              and     r2, r4
  FFF010B6  7C25              btst    #2, r5
  FFF010B8  16                beq.s   loc_FFF010BE  ; XREF OUT: 0xFFF010BE:loc_FFF010BE
  FFF010B9  6104              cmp     #0, r4
  FFF010BB  1E                bne.s   loc_FFF010C1  ; XREF OUT: 0xFFF010C1:loc_FFF010C1
  FFF010BC  2E0D              bra.b   loc_FFF010C9  ; XREF OUT: 0xFFF010C9:loc_FFF010C9
loc_FFF010BE:
  ; XREF IN: 0xFFF010B8(Code_Near_Jump)
  FFF010BE  4724              cmp     r2, r4
  FFF010C0  19                bne.s   loc_FFF010C9  ; XREF OUT: 0xFFF010C9:loc_FFF010C9
loc_FFF010C1:
  ; XREF IN: 0xFFF010BB(Code_Near_Jump)
  FFF010C1  EFF3              mov.l   r15, r3
  FFF010C3  EF61              mov.l   r6, r1
  FFF010C5  05D00200          bsr.a   sub_FFF01395  ; XREF OUT: 0xFFF01395:sub_FFF01395
loc_FFF010C9:
  ; XREF IN: 0xFFF010BC(Code_Near_Jump), 0xFFF010C0(Code_Near_Jump)
  FFF010C9  5871              movu.b  [r7], r1
  FFF010CB  754210            mov.l   #10h, r2
  FFF010CE  0597F7FF          bsr.a   sub_FFF00865  ; XREF OUT: 0xFFF00865:sub_FFF00865
  FFF010D2  EF61              mov.l   r6, r1
  FFF010D4  6F67              popm    r6-r7
  FFF010D6  04EB0200          bra.a   sub_FFF013C1  ; XREF OUT: 0xFFF013C1:sub_FFF013C1
