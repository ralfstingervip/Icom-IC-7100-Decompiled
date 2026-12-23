; ============================================================================
; Function: sub_FFF79609
; Address:  0xFFF79609 - 0xFFF79655 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF79674 (sub_FFF79655) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF794EF (sub_FFF794EF) [Code_Near_Call]
; ============================================================================

sub_FFF79609:
  ; XREF IN: 0xFFF7963C(Code_Near_Call), 0xFFF79674(Code_Near_Call)
  FFF79609  6E69              pushm   r6-r9
  FFF7960B  EF36              mov.l   r3, r6
  FFF7960D  EF29              mov.l   r2, r9
  FFF7960F  EF18              mov.l   r1, r8
  FFF79611  6607              mov.l   #0, r7
  FFF79613  2E39              bra.b   loc_FFF7964C  ; XREF OUT: 0xFFF7964C:loc_FFF7964C
loc_FFF79615:
  ; XREF IN: 0xFFF7964E(Code_Near_Jump)
  FFF79615  4797              cmp     r9, r7
  FFF79617  2839              bge.b   loc_FFF79650  ; XREF OUT: 0xFFF79650:loc_FFF79650
  FFF79619  EF62              mov.l   r6, r2
  FFF7961B  EF81              mov.l   r8, r1
  FFF7961D  39D2FE            bsr.w   sub_FFF794EF  ; XREF OUT: 0xFFF794EF:sub_FFF794EF
  FFF79620  72668000          add     #80h, r6, r6
  FFF79624  6101              cmp     #0, r1
  FFF79626  10                beq.s   loc_FFF7962E  ; XREF OUT: 0xFFF7962E:loc_FFF7962E
  FFF79627  FB1AEAB9          mov.l   #-4616h, r1
  FFF7962B  3F6904            rtsd    #10h, r6-r9
loc_FFF7962E:
  ; XREF IN: 0xFFF79626(Code_Near_Jump)
  FFF7962E  ED8106            mov.l   18h[r8], r1
  FFF79631  6217              add     #1, r7
  FFF79633  6101              cmp     #0, r1
  FFF79635  2014              beq.b   loc_FFF79649  ; XREF OUT: 0xFFF79649:loc_FFF79649
  FFF79637  FF0279            sub     r7, r9, r2
  FFF7963A  EF63              mov.l   r6, r3
  FFF7963C  39CDFF            bsr.w   sub_FFF79609  ; XREF OUT: 0xFFF79609:sub_FFF79609
  FFF7963F  6101              cmp     #0, r1
  FFF79641  2911              blt.b   loc_FFF79652  ; XREF OUT: 0xFFF79652:loc_FFF79652
  FFF79643  4B17              add     r1, r7
  FFF79645  6C71              shll    #7, r1
  FFF79647  4B16              add     r1, r6
loc_FFF79649:
  ; XREF IN: 0xFFF79635(Code_Near_Jump)
  FFF79649  ED8807            mov.l   1Ch[r8], r8
loc_FFF7964C:
  ; XREF IN: 0xFFF79613(Code_Near_Jump)
  FFF7964C  6108              cmp     #0, r8
  FFF7964E  21C7              bne.b   loc_FFF79615  ; XREF OUT: 0xFFF79615:loc_FFF79615
loc_FFF79650:
  ; XREF IN: 0xFFF79617(Code_Near_Jump)
  FFF79650  EF71              mov.l   r7, r1
loc_FFF79652:
  ; XREF IN: 0xFFF79641(Code_Near_Jump)
  FFF79652  3F6904            rtsd    #10h, r6-r9
