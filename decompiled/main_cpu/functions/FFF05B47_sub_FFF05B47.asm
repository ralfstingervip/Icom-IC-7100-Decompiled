; ============================================================================
; Function: sub_FFF05B47
; Address:  0xFFF05B47 - 0xFFF05B87 (size=64 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
;   -> 0xFFF05814 (sub_FFF05814) [Code_Near_Call]
;   -> 0xFFF058BA (sub_FFF058BA) [Code_Near_Call]
; ============================================================================

sub_FFF05B47:
  ; XREF IN: 0xFFF7F67C(Data_Offset)
  FFF05B47  7EA6              push.l  r6
  FFF05B49  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF05B4F  6626              mov.l   #2, r6
  FFF05B51  F55732            btst    #7, 32h[r5].b
  FFF05B54  11                beq.s   loc_FFF05B5D  ; XREF OUT: 0xFFF05B5D:loc_FFF05B5D
  FFF05B55  05904303          bsr.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
  FFF05B59  EF16              mov.l   r1, r6
  FFF05B5B  2E27              bra.b   loc_FFF05B82  ; XREF OUT: 0xFFF05B82:loc_FFF05B82
loc_FFF05B5D:
  ; XREF IN: 0xFFF05B54(Code_Near_Jump)
  FFF05B5D  FB4284020000      mov.l   #byte_284, r4  ; XREF OUT: 0x00000284:byte_284
  FFF05B63  5845              movu.b  [r4], r5
  FFF05B65  6105              cmp     #0, r5
  FFF05B67  2114              bne.b   loc_FFF05B7B  ; XREF OUT: 0xFFF05B7B:loc_FFF05B7B
  FFF05B69  39ABFC            bsr.w   sub_FFF05814  ; XREF OUT: 0xFFF05814:sub_FFF05814
  FFF05B6C  FB4284020000      mov.l   #byte_284, r4  ; XREF OUT: 0x00000284:byte_284
  FFF05B72  5845              movu.b  [r4], r5
  FFF05B74  6105              cmp     #0, r5
  FFF05B76  200C              beq.b   loc_FFF05B82  ; XREF OUT: 0xFFF05B82:loc_FFF05B82
  FFF05B78  6616              mov.l   #1, r6
  FFF05B7A  08                bra.s   loc_FFF05B82  ; XREF OUT: 0xFFF05B82:loc_FFF05B82
loc_FFF05B7B:
  ; XREF IN: 0xFFF05B67(Code_Near_Jump)
  FFF05B7B  6602              mov.l   #0, r2
  FFF05B7D  6611              mov.l   #1, r1
  FFF05B7F  393BFD            bsr.w   sub_FFF058BA  ; XREF OUT: 0xFFF058BA:sub_FFF058BA
loc_FFF05B82:
  ; XREF IN: 0xFFF05B5B(Code_Near_Jump), 0xFFF05B76(Code_Near_Jump), 0xFFF05B7A(Code_Near_Jump)
  FFF05B82  EF61              mov.l   r6, r1
  FFF05B84  3F6601            rtsd    #4, r6-r6
