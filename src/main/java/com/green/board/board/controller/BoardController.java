package com.green.board.board.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.green.board.menus.dto.MenuDto;
import com.green.board.menus.mapper.MenuMapper;

@Controller
@RequestMapping("/Board")
public class BoardController {
	
	@Autowired
	private MenuMapper menuMapper;

	// /Board/List
	@GetMapping("/List")
	public  ModelAndView  list(String menu_id) {
		
		List<MenuDto> menuList = menuMapper.getMenuList();
		
		ModelAndView  mv  =  new ModelAndView();
		
		mv.addObject("menuList", menuList);
		mv.addObject("menu_id", menu_id);
		mv.setViewName("board/list");
		
		return        mv;
	}
	
	// /Board/WriteForm
	@GetMapping("/WriteForm")
	public  ModelAndView  writeForm() {
		
		List<MenuDto> menuList = menuMapper.getMenuList();
		
		ModelAndView  mv  =  new ModelAndView();
		
		mv.addObject("menuList", menuList);
		mv.setViewName("board/write");
		
		return        mv;
	}
}








