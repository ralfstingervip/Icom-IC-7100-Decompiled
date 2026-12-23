; ============================================================================
; Function: sub_FFF2070A
; Address:  0xFFF2070A - 0xFFF2076D (size=99 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF207B7 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF20834 (sub_FFF2076D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2B194 (sub_FFF2B194) [Code_Near_Call]
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF2070A:
  ; XREF IN: 0xFFF207B7(Code_Near_Call), 0xFFF20834(Code_Near_Call)
  FFF2070A  6E67              pushm   r6-r7
  FFF2070C  5B16              movu.b  r1, r6
  FFF2070E  FB42DAC20000      mov.l   #byte_C2DA, r4  ; XREF OUT: 0x0000C2DA:byte_C2DA
  FFF20714  FEC645            movu.b  [r6, r4], r5
  FFF20717  6105              cmp     #0, r5
  FFF20719  214D              bne.b   loc_FFF20766  ; XREF OUT: 0xFFF20766:loc_FFF20766
  FFF2071B  0579AA00          bsr.a   sub_FFF2B194  ; XREF OUT: 0xFFF2B194:sub_FFF2B194
  FFF2071F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20725  6607              mov.l   #0, r7
  FFF20727  F5574A            btst    #7, 4Ah[r5].b
  FFF2072A  1A                bne.s   loc_FFF20734  ; XREF OUT: 0xFFF20734:loc_FFF20734
  FFF2072B  F5564A            btst    #6, 4Ah[r5].b
  FFF2072E  203A              beq.b   loc_FFF20768  ; XREF OUT: 0xFFF20768:loc_FFF20768
  FFF20730  F457              btst    #7, [r5].b
  FFF20732  2136              bne.b   loc_FFF20768  ; XREF OUT: 0xFFF20768:loc_FFF20768
loc_FFF20734:
  ; XREF IN: 0xFFF2072A(Code_Near_Jump)
  FFF20734  05BCA900          bsr.a   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF20738  FB424ED50000      mov.l   #byte_D54E, r4  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2073E  B141              movu.b  4[r4], r1
  FFF20740  64F1              and     #0Fh, r1
  FFF20742  0537DDFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF20746  4716              cmp     r1, r6
  FFF20748  201E              beq.b   loc_FFF20766  ; XREF OUT: 0xFFF20766:loc_FFF20766
  FFF2074A  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20750  F456              btst    #6, [r5].b
  FFF20752  2016              beq.b   loc_FFF20768  ; XREF OUT: 0xFFF20768:loc_FFF20768
  FFF20754  FB424ED50000      mov.l   #byte_D54E, r4  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2075A  594128            movu.b  28h[r4], r1
  FFF2075D  64F1              and     #0Fh, r1
  FFF2075F  051ADDFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF20763  4716              cmp     r1, r6
  FFF20765  1B                bne.s   loc_FFF20768  ; XREF OUT: 0xFFF20768:loc_FFF20768
loc_FFF20766:
  ; XREF IN: 0xFFF20719(Code_Near_Jump), 0xFFF20748(Code_Near_Jump)
  FFF20766  6617              mov.l   #1, r7
loc_FFF20768:
  ; XREF IN: 0xFFF2072E(Code_Near_Jump), 0xFFF20732(Code_Near_Jump), 0xFFF20752(Code_Near_Jump), 0xFFF20765(Code_Near_Jump)
  FFF20768  EF71              mov.l   r7, r1
  FFF2076A  3F6702            rtsd    #8, r6-r7
