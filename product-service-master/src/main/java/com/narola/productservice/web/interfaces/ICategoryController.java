package com.narola.productservice.web.interfaces;

import com.narola.productservice.dto.APIErrorResponse;
import com.narola.productservice.dto.APIResponse;
import com.narola.productservice.dto.CategoryDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.enums.ParameterIn;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;

@Tag(name = "CategoryController", description = "This controller is responsible for performing create, update " +
        "get and delete operations on categories.")
public interface ICategoryController {

    @Operation(summary = "API for creating a category.", description = "It is responsible for " +
            "creating a category provided as a JSON.",
            responses = {
                    @ApiResponse(responseCode = "200",
                            description = "On successfully creating a category."),
                    @ApiResponse(responseCode = "400",
                            description = "In cases where request " +
                                    "does not meet the validation criteria.",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class))),
                    @ApiResponse(responseCode = "500",
                            description = "When nothing is passed as request body to create or some " +
                                    "internal server error",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class))),
                    @ApiResponse(responseCode = "401",
                            description = "When user is not authorized.",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class)))
            })
    ResponseEntity<APIResponse<CategoryDTO>> createCategory(
            @RequestBody @Validated CategoryDTO categoryDTO,
            BindingResult bindingResult);

    @Operation(summary = "API for updating a category.", description = "It is responsible for " +
            "updating a category provided as a JSON.",
            parameters = {
                    @Parameter(in = ParameterIn.PATH, name = "category Id", required = true,
                            schema = @Schema(type = "string", format = "uuid", description = "The category " +
                                    "provided in path to update requested category."))
            },
            responses = {
                    @ApiResponse(responseCode = "200",
                            description = "On successfully updating a category."),
                    @ApiResponse(responseCode = "400",
                            description = "In cases where request " +
                                    "does not meet the validation criteria.",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class))),
                    @ApiResponse(responseCode = "500",
                            description = "When nothing is passed as request body to create or some " +
                                    "internal server error",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class))),
                    @ApiResponse(responseCode = "401",
                            description = "When user is not authorized.",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class)))
            })
    ResponseEntity<APIResponse<CategoryDTO>> updateCategory(
            @PathVariable String categoryId, @RequestBody @Validated CategoryDTO categoryDTO,
            BindingResult bindingResult);

    @Operation(summary = "API for deleting a category.", description = "It is responsible for deleting " +
            "requested category using category Id.",
            parameters = {
                    @Parameter(in = ParameterIn.PATH, name = "category Id", required = true,
                            schema = @Schema(type = "string", format = "uuid",
                                    description = "The categoryId provided in path to delete requested category."
                            ))},
            responses = {
                    @ApiResponse(responseCode = "200",
                            description = "On successfully deleting requested category."),
                    @ApiResponse(responseCode = "400",
                            description = "When there is no category found for requested category Id or category cannot be deleted" +
                                    "because of products registered under this category.",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class))),
                    @ApiResponse(responseCode = "401",
                            description = "When user is not authorized.",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class))),
                    @ApiResponse(responseCode = "500",
                            description = "Some internal server error",
                            content = @Content(mediaType = "application/json",
                                    schema = @Schema(implementation = APIErrorResponse.class))),
            }
    )
    ResponseEntity<APIResponse<Void>> deleteCategoryById(
            @PathVariable String categoryId);

}
