; ============================================================================
; Function: sub_FFF4E5F4
; Address:  0xFFF4E5F4 - 0xFFF4E661 (size=109 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28E7A (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF4E662 (sub_FFF4E661) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

sub_FFF4E5F4:
  ; XREF IN: 0xFFF28E7A(Code_Near_Call), 0xFFF4E662(Code_Near_Call)
  FFF4E5F4  6E6A              pushm   r6-r10
  FFF4E5F6  FB4228DA0000      mov.l   #byte_DA28, r4  ; XREF OUT: 0x0000DA28:byte_DA28
  FFF4E5FC  5845              movu.b  [r4], r5
  FFF4E5FE  6105              cmp     #0, r5
  FFF4E600  215E              bne.b   loc_FFF4E65E  ; XREF OUT: 0xFFF4E65E:loc_FFF4E65E
  FFF4E602  FBA270080000      mov.l   #byte_870, r10  ; XREF OUT: 0x00000870:byte_870
  FFF4E608  58A5              movu.b  [r10], r5
  FFF4E60A  6115              cmp     #1, r5
  FFF4E60C  2111              bne.b   loc_FFF4E61D  ; XREF OUT: 0xFFF4E61D:loc_FFF4E61D
  FFF4E60E  EDA303            mov.l   0Ch[r10], r3
  FFF4E611  EDA202            mov.l   8[r10], r2
  FFF4E614  EDA101            mov.l   4[r10], r1
  FFF4E617  05978FFC          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF4E61B  2E40              bra.b   loc_FFF4E65B  ; XREF OUT: 0xFFF4E65B:loc_FFF4E65B
loc_FFF4E61D:
  ; XREF IN: 0xFFF4E60C(Code_Near_Jump)
  FFF4E61D  6125              cmp     #2, r5
  FFF4E61F  213F              bne.b   loc_FFF4E65E  ; XREF OUT: 0xFFF4E65E:loc_FFF4E65E
  FFF4E621  EDA401            mov.l   4[r10], r4
  FFF4E624  754620            mov.l   #20h, r6 ; ' '
  FFF4E627  EF48              mov.l   r4, r8
  FFF4E629  75241F            and     #1Fh, r4
  FFF4E62C  EDA503            mov.l   0Ch[r10], r5
  FFF4E62F  4346              sub     r4, r6
  FFF4E631  EDA902            mov.l   8[r10], r9
  FFF4E634  4765              cmp     r6, r5
  FFF4E636  2204              bgeu.b  loc_FFF4E63A  ; XREF OUT: 0xFFF4E63A:loc_FFF4E63A
  FFF4E638  EF56              mov.l   r5, r6
loc_FFF4E63A:
  ; XREF IN: 0xFFF4E636(Code_Near_Jump)
  FFF4E63A  FF0765            sub     r6, r5, r7
  FFF4E63D  EF81              mov.l   r8, r1
  FFF4E63F  EF92              mov.l   r9, r2
  FFF4E641  EF63              mov.l   r6, r3
  FFF4E643  050A8FFC          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF4E647  6107              cmp     #0, r7
  FFF4E649  2012              beq.b   loc_FFF4E65B  ; XREF OUT: 0xFFF4E65B:loc_FFF4E65B
  FFF4E64B  4B68              add     r6, r8
  FFF4E64D  4B69              add     r6, r9
  FFF4E64F  E7A801            mov.l   r8, 4[r10]
  FFF4E652  E7A902            mov.l   r9, 8[r10]
  FFF4E655  E7A703            mov.l   r7, 0Ch[r10]
  FFF4E658  3F6A05            rtsd    #14h, r6-r10
loc_FFF4E65B:
  ; XREF IN: 0xFFF4E61B(Code_Near_Jump), 0xFFF4E649(Code_Near_Jump)
  FFF4E65B  F8A400            mov.b   #0, [r10]
loc_FFF4E65E:
  ; XREF IN: 0xFFF4E600(Code_Near_Jump), 0xFFF4E61F(Code_Near_Jump)
  FFF4E65E  3F6A05            rtsd    #14h, r6-r10
