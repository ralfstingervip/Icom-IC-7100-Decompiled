; ============================================================================
; Function: sub_FFF4C15B
; Address:  0xFFF4C15B - 0xFFF4C198 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF384C8 (sub_FFF384C8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF4C15B:
  ; XREF IN: 0xFFF384C8(Code_Near_Call)
  FFF4C15B  FB32FA390000      mov.l   #byte_39FA, r3  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C161  593597            movu.b  97h[r3], r5
  FFF4C164  6105              cmp     #0, r5
  FFF4C166  2010              beq.b   loc_FFF4C176  ; XREF OUT: 0xFFF4C176:loc_FFF4C176
  FFF4C168  6115              cmp     #1, r5
  FFF4C16A  2011              beq.b   loc_FFF4C17B  ; XREF OUT: 0xFFF4C17B:loc_FFF4C17B
  FFF4C16C  6125              cmp     #2, r5
  FFF4C16E  2012              beq.b   loc_FFF4C180  ; XREF OUT: 0xFFF4C180:loc_FFF4C180
  FFF4C170  6155              cmp     #5, r5
  FFF4C172  2013              beq.b   loc_FFF4C185  ; XREF OUT: 0xFFF4C185:loc_FFF4C185
  FFF4C174  2E23              bra.b   loc_FFF4C197  ; XREF OUT: 0xFFF4C197:loc_FFF4C197
loc_FFF4C176:
  ; XREF IN: 0xFFF4C166(Code_Near_Jump)
  FFF4C176  7541BB            mov.l   #-45h, r1
  FFF4C179  2E1A              bra.b   loc_FFF4C193  ; XREF OUT: 0xFFF4C193:loc_FFF4C193
loc_FFF4C17B:
  ; XREF IN: 0xFFF4C16A(Code_Near_Jump)
  FFF4C17B  7541BC            mov.l   #-44h, r1
  FFF4C17E  2E15              bra.b   loc_FFF4C193  ; XREF OUT: 0xFFF4C193:loc_FFF4C193
loc_FFF4C180:
  ; XREF IN: 0xFFF4C16E(Code_Near_Jump)
  FFF4C180  7541BD            mov.l   #-43h, r1
  FFF4C183  2E10              bra.b   loc_FFF4C193  ; XREF OUT: 0xFFF4C193:loc_FFF4C193
loc_FFF4C185:
  ; XREF IN: 0xFFF4C172(Code_Near_Jump)
  FFF4C185  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF4C18B  5C45              movu.w  [r4], r5
  FFF4C18D  7541BA            mov.l   #-46h, r1
  FFF4C190  C735B0            mov.b   r5, 0B0h[r3]
loc_FFF4C193:
  ; XREF IN: 0xFFF4C179(Code_Near_Jump), 0xFFF4C17E(Code_Near_Jump), 0xFFF4C183(Code_Near_Jump)
  FFF4C193  045AFFFE          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF4C197:
  ; XREF IN: 0xFFF4C174(Code_Near_Jump)
  FFF4C197  02                rts
